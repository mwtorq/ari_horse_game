import SceneKit
import UIKit

/// Soft HT SoftWashBoardMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftWashBoardMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addPniBlooms(on: root)
        addPniStems(on: root)
        addPniLeaves(on: root)
        addPniBees(on: root)
        addPniDew(on: root)
        addPniGrass(on: root)
        addPniButterfly(on: root)
        addPniStone(on: root)
        addPniSoil(on: root)
        addPniCloth(on: root)
        addPniBase(on: root)
        addPniShadow(on: root)
        polishSoftWashBoardMossCrestMaterials(on: root)
    }

    private static func addPniBlooms(on root: SCNNode) {
        if root.childNode(withName: "htPniBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPniBlooms"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let b = GeometryKit3D.softWashBoardMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addPniStems(on root: SCNNode) {
        if root.childNode(withName: "htPniStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPniStems"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let st = GeometryKit3D.softWashBoardMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addPniLeaves(on root: SCNNode) {
        if root.childNode(withName: "htPniLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPniLeaves"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let l = GeometryKit3D.softWashBoardMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addPniBees(on root: SCNNode) {
        if root.childNode(withName: "htPniBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPniBees"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let b = GeometryKit3D.softWashBoardMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addPniDew(on root: SCNNode) {
        if root.childNode(withName: "htPniDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPniDew"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<4 {
            let d = GeometryKit3D.softWashBoardMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addPniGrass(on root: SCNNode) {
        if root.childNode(withName: "htPniGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPniGrass"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let g = GeometryKit3D.softWashBoardMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addPniButterfly(on root: SCNNode) {
        if root.childNode(withName: "htPniButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPniButterfly"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<2 {
            let b = GeometryKit3D.softWashBoardMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addPniStone(on root: SCNNode) {
        if root.childNode(withName: "htPniStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPniStone"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let st = GeometryKit3D.softWashBoardMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addPniSoil(on root: SCNNode) {
        if root.childNode(withName: "htPniSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPniSoil"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softWashBoardMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addPniCloth(on root: SCNNode) {
        if root.childNode(withName: "htPniCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPniCloth"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softWashBoardMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addPniBase(on root: SCNNode) {
        if root.childNode(withName: "htPniBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPniBase"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softWashBoardMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addPniShadow(on root: SCNNode) {
        if root.childNode(withName: "htPniShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPniShadow"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softWashBoardMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftWashBoardMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}

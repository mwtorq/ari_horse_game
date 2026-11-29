import SceneKit
import UIKit

/// Soft HT SoftThimbleMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftThimbleMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addIniBlooms(on: root)
        addIniStems(on: root)
        addIniLeaves(on: root)
        addIniBees(on: root)
        addIniDew(on: root)
        addIniGrass(on: root)
        addIniButterfly(on: root)
        addIniStone(on: root)
        addIniSoil(on: root)
        addIniCloth(on: root)
        addIniBase(on: root)
        addIniShadow(on: root)
        polishSoftThimbleMossCrestMaterials(on: root)
    }

    private static func addIniBlooms(on root: SCNNode) {
        if root.childNode(withName: "htIniBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIniBlooms"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<8 {
            let b = GeometryKit3D.softThimbleMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addIniStems(on root: SCNNode) {
        if root.childNode(withName: "htIniStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIniStems"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<8 {
            let st = GeometryKit3D.softThimbleMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addIniLeaves(on root: SCNNode) {
        if root.childNode(withName: "htIniLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIniLeaves"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<5 {
            let l = GeometryKit3D.softThimbleMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addIniBees(on root: SCNNode) {
        if root.childNode(withName: "htIniBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIniBees"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<3 {
            let b = GeometryKit3D.softThimbleMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addIniDew(on root: SCNNode) {
        if root.childNode(withName: "htIniDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIniDew"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<4 {
            let d = GeometryKit3D.softThimbleMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addIniGrass(on root: SCNNode) {
        if root.childNode(withName: "htIniGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIniGrass"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<5 {
            let g = GeometryKit3D.softThimbleMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addIniButterfly(on root: SCNNode) {
        if root.childNode(withName: "htIniButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIniButterfly"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<2 {
            let b = GeometryKit3D.softThimbleMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addIniStone(on root: SCNNode) {
        if root.childNode(withName: "htIniStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIniStone"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<3 {
            let st = GeometryKit3D.softThimbleMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addIniSoil(on root: SCNNode) {
        if root.childNode(withName: "htIniSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIniSoil"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softThimbleMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addIniCloth(on root: SCNNode) {
        if root.childNode(withName: "htIniCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIniCloth"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softThimbleMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addIniBase(on root: SCNNode) {
        if root.childNode(withName: "htIniBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIniBase"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softThimbleMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addIniShadow(on root: SCNNode) {
        if root.childNode(withName: "htIniShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIniShadow"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softThimbleMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftThimbleMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}

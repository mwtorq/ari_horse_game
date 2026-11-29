import SceneKit
import UIKit

/// Soft HT SoftChipperShredMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftChipperShredMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addDOUBlooms(on: root)
        addDOUStems(on: root)
        addDOULeaves(on: root)
        addDOUBees(on: root)
        addDOUDew(on: root)
        addDOUGrass(on: root)
        addDOUButterfly(on: root)
        addDOUStone(on: root)
        addDOUSoil(on: root)
        addDOUCloth(on: root)
        addDOUBase(on: root)
        addDOUShadow(on: root)
        polishSoftChipperShredMossCrestMaterials(on: root)
    }

    private static func addDOUBlooms(on root: SCNNode) {
        if root.childNode(withName: "htDOUBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDOUBlooms"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let b = GeometryKit3D.softChipperShredMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDOUStems(on root: SCNNode) {
        if root.childNode(withName: "htDOUStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDOUStems"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let st = GeometryKit3D.softChipperShredMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addDOULeaves(on root: SCNNode) {
        if root.childNode(withName: "htDOULeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDOULeaves"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let l = GeometryKit3D.softChipperShredMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addDOUBees(on root: SCNNode) {
        if root.childNode(withName: "htDOUBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDOUBees"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let b = GeometryKit3D.softChipperShredMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDOUDew(on root: SCNNode) {
        if root.childNode(withName: "htDOUDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDOUDew"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<4 {
            let d = GeometryKit3D.softChipperShredMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addDOUGrass(on root: SCNNode) {
        if root.childNode(withName: "htDOUGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDOUGrass"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let g = GeometryKit3D.softChipperShredMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addDOUButterfly(on root: SCNNode) {
        if root.childNode(withName: "htDOUButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDOUButterfly"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<2 {
            let b = GeometryKit3D.softChipperShredMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDOUStone(on root: SCNNode) {
        if root.childNode(withName: "htDOUStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDOUStone"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let st = GeometryKit3D.softChipperShredMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addDOUSoil(on root: SCNNode) {
        if root.childNode(withName: "htDOUSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDOUSoil"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softChipperShredMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDOUCloth(on root: SCNNode) {
        if root.childNode(withName: "htDOUCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDOUCloth"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softChipperShredMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDOUBase(on root: SCNNode) {
        if root.childNode(withName: "htDOUBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDOUBase"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softChipperShredMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDOUShadow(on root: SCNNode) {
        if root.childNode(withName: "htDOUShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDOUShadow"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softChipperShredMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftChipperShredMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}

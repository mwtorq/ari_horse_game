import SceneKit
import UIKit

/// Soft HT SoftEmeryClothMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftEmeryClothMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addCTUBlooms(on: root)
        addCTUStems(on: root)
        addCTULeaves(on: root)
        addCTUBees(on: root)
        addCTUDew(on: root)
        addCTUGrass(on: root)
        addCTUButterfly(on: root)
        addCTUStone(on: root)
        addCTUSoil(on: root)
        addCTUCloth(on: root)
        addCTUBase(on: root)
        addCTUShadow(on: root)
        polishSoftEmeryClothMossCrestMaterials(on: root)
    }

    private static func addCTUBlooms(on root: SCNNode) {
        if root.childNode(withName: "htCTUBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCTUBlooms"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let b = GeometryKit3D.softEmeryClothMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCTUStems(on root: SCNNode) {
        if root.childNode(withName: "htCTUStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCTUStems"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let st = GeometryKit3D.softEmeryClothMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addCTULeaves(on root: SCNNode) {
        if root.childNode(withName: "htCTULeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCTULeaves"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let l = GeometryKit3D.softEmeryClothMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addCTUBees(on root: SCNNode) {
        if root.childNode(withName: "htCTUBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCTUBees"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let b = GeometryKit3D.softEmeryClothMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCTUDew(on root: SCNNode) {
        if root.childNode(withName: "htCTUDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCTUDew"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<4 {
            let d = GeometryKit3D.softEmeryClothMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addCTUGrass(on root: SCNNode) {
        if root.childNode(withName: "htCTUGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCTUGrass"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let g = GeometryKit3D.softEmeryClothMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addCTUButterfly(on root: SCNNode) {
        if root.childNode(withName: "htCTUButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCTUButterfly"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<2 {
            let b = GeometryKit3D.softEmeryClothMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCTUStone(on root: SCNNode) {
        if root.childNode(withName: "htCTUStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCTUStone"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let st = GeometryKit3D.softEmeryClothMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addCTUSoil(on root: SCNNode) {
        if root.childNode(withName: "htCTUSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCTUSoil"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softEmeryClothMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCTUCloth(on root: SCNNode) {
        if root.childNode(withName: "htCTUCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCTUCloth"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softEmeryClothMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCTUBase(on root: SCNNode) {
        if root.childNode(withName: "htCTUBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCTUBase"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softEmeryClothMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCTUShadow(on root: SCNNode) {
        if root.childNode(withName: "htCTUShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCTUShadow"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softEmeryClothMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftEmeryClothMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}

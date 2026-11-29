import SceneKit
import UIKit

/// Soft HT SoftGinghamClothMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftGinghamClothMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addQbuBlooms(on: root)
        addQbuStems(on: root)
        addQbuLeaves(on: root)
        addQbuBees(on: root)
        addQbuDew(on: root)
        addQbuGrass(on: root)
        addQbuButterfly(on: root)
        addQbuStone(on: root)
        addQbuSoil(on: root)
        addQbuCloth(on: root)
        addQbuBase(on: root)
        addQbuShadow(on: root)
        polishSoftGinghamClothMossCrestMaterials(on: root)
    }

    private static func addQbuBlooms(on root: SCNNode) {
        if root.childNode(withName: "htQbuBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htQbuBlooms"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let b = GeometryKit3D.softGinghamClothMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addQbuStems(on root: SCNNode) {
        if root.childNode(withName: "htQbuStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htQbuStems"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let st = GeometryKit3D.softGinghamClothMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addQbuLeaves(on root: SCNNode) {
        if root.childNode(withName: "htQbuLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htQbuLeaves"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let l = GeometryKit3D.softGinghamClothMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addQbuBees(on root: SCNNode) {
        if root.childNode(withName: "htQbuBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htQbuBees"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let b = GeometryKit3D.softGinghamClothMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addQbuDew(on root: SCNNode) {
        if root.childNode(withName: "htQbuDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htQbuDew"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<4 {
            let d = GeometryKit3D.softGinghamClothMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addQbuGrass(on root: SCNNode) {
        if root.childNode(withName: "htQbuGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htQbuGrass"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let g = GeometryKit3D.softGinghamClothMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addQbuButterfly(on root: SCNNode) {
        if root.childNode(withName: "htQbuButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htQbuButterfly"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<2 {
            let b = GeometryKit3D.softGinghamClothMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addQbuStone(on root: SCNNode) {
        if root.childNode(withName: "htQbuStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htQbuStone"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let st = GeometryKit3D.softGinghamClothMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addQbuSoil(on root: SCNNode) {
        if root.childNode(withName: "htQbuSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htQbuSoil"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softGinghamClothMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addQbuCloth(on root: SCNNode) {
        if root.childNode(withName: "htQbuCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htQbuCloth"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softGinghamClothMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addQbuBase(on root: SCNNode) {
        if root.childNode(withName: "htQbuBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htQbuBase"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softGinghamClothMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addQbuShadow(on root: SCNNode) {
        if root.childNode(withName: "htQbuShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htQbuShadow"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softGinghamClothMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftGinghamClothMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}

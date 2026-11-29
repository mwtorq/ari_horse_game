import SceneKit
import UIKit

/// Soft HT SoftHayloftJoistMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftHayloftJoistMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addGTGBlooms(on: root)
        addGTGStems(on: root)
        addGTGLeaves(on: root)
        addGTGBees(on: root)
        addGTGDew(on: root)
        addGTGGrass(on: root)
        addGTGButterfly(on: root)
        addGTGStone(on: root)
        addGTGSoil(on: root)
        addGTGCloth(on: root)
        addGTGBase(on: root)
        addGTGShadow(on: root)
        polishSoftHayloftJoistMossCrestMaterials(on: root)
    }

    private static func addGTGBlooms(on root: SCNNode) {
        if root.childNode(withName: "htGTGBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGTGBlooms"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let b = GeometryKit3D.softHayloftJoistMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGTGStems(on root: SCNNode) {
        if root.childNode(withName: "htGTGStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGTGStems"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let st = GeometryKit3D.softHayloftJoistMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addGTGLeaves(on root: SCNNode) {
        if root.childNode(withName: "htGTGLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGTGLeaves"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let l = GeometryKit3D.softHayloftJoistMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addGTGBees(on root: SCNNode) {
        if root.childNode(withName: "htGTGBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGTGBees"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let b = GeometryKit3D.softHayloftJoistMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGTGDew(on root: SCNNode) {
        if root.childNode(withName: "htGTGDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGTGDew"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<4 {
            let d = GeometryKit3D.softHayloftJoistMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addGTGGrass(on root: SCNNode) {
        if root.childNode(withName: "htGTGGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGTGGrass"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let g = GeometryKit3D.softHayloftJoistMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addGTGButterfly(on root: SCNNode) {
        if root.childNode(withName: "htGTGButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGTGButterfly"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<2 {
            let b = GeometryKit3D.softHayloftJoistMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGTGStone(on root: SCNNode) {
        if root.childNode(withName: "htGTGStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGTGStone"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let st = GeometryKit3D.softHayloftJoistMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addGTGSoil(on root: SCNNode) {
        if root.childNode(withName: "htGTGSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGTGSoil"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softHayloftJoistMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGTGCloth(on root: SCNNode) {
        if root.childNode(withName: "htGTGCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGTGCloth"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softHayloftJoistMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGTGBase(on root: SCNNode) {
        if root.childNode(withName: "htGTGBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGTGBase"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softHayloftJoistMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGTGShadow(on root: SCNNode) {
        if root.childNode(withName: "htGTGShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGTGShadow"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softHayloftJoistMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftHayloftJoistMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}

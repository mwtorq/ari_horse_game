import SceneKit
import UIKit

/// Soft HT SoftGroomKitShelfMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftGroomKitShelfMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addHKWBlooms(on: root)
        addHKWStems(on: root)
        addHKWLeaves(on: root)
        addHKWBees(on: root)
        addHKWDew(on: root)
        addHKWGrass(on: root)
        addHKWButterfly(on: root)
        addHKWStone(on: root)
        addHKWSoil(on: root)
        addHKWCloth(on: root)
        addHKWBase(on: root)
        addHKWShadow(on: root)
        polishSoftGroomKitShelfMossCrestMaterials(on: root)
    }

    private static func addHKWBlooms(on root: SCNNode) {
        if root.childNode(withName: "htHKWBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHKWBlooms"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let b = GeometryKit3D.softGroomKitShelfMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHKWStems(on root: SCNNode) {
        if root.childNode(withName: "htHKWStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHKWStems"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let st = GeometryKit3D.softGroomKitShelfMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addHKWLeaves(on root: SCNNode) {
        if root.childNode(withName: "htHKWLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHKWLeaves"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let l = GeometryKit3D.softGroomKitShelfMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addHKWBees(on root: SCNNode) {
        if root.childNode(withName: "htHKWBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHKWBees"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let b = GeometryKit3D.softGroomKitShelfMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHKWDew(on root: SCNNode) {
        if root.childNode(withName: "htHKWDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHKWDew"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<4 {
            let d = GeometryKit3D.softGroomKitShelfMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addHKWGrass(on root: SCNNode) {
        if root.childNode(withName: "htHKWGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHKWGrass"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let g = GeometryKit3D.softGroomKitShelfMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addHKWButterfly(on root: SCNNode) {
        if root.childNode(withName: "htHKWButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHKWButterfly"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<2 {
            let b = GeometryKit3D.softGroomKitShelfMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHKWStone(on root: SCNNode) {
        if root.childNode(withName: "htHKWStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHKWStone"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let st = GeometryKit3D.softGroomKitShelfMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addHKWSoil(on root: SCNNode) {
        if root.childNode(withName: "htHKWSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHKWSoil"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softGroomKitShelfMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHKWCloth(on root: SCNNode) {
        if root.childNode(withName: "htHKWCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHKWCloth"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softGroomKitShelfMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHKWBase(on root: SCNNode) {
        if root.childNode(withName: "htHKWBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHKWBase"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softGroomKitShelfMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHKWShadow(on root: SCNNode) {
        if root.childNode(withName: "htHKWShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHKWShadow"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softGroomKitShelfMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftGroomKitShelfMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}

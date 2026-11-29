import SceneKit
import UIKit

/// Soft HT SoftGroomKitOilMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftGroomKitOilMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addHKMBlooms(on: root)
        addHKMStems(on: root)
        addHKMLeaves(on: root)
        addHKMBees(on: root)
        addHKMDew(on: root)
        addHKMGrass(on: root)
        addHKMButterfly(on: root)
        addHKMStone(on: root)
        addHKMSoil(on: root)
        addHKMCloth(on: root)
        addHKMBase(on: root)
        addHKMShadow(on: root)
        polishSoftGroomKitOilMossCrestMaterials(on: root)
    }

    private static func addHKMBlooms(on root: SCNNode) {
        if root.childNode(withName: "htHKMBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHKMBlooms"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let b = GeometryKit3D.softGroomKitOilMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHKMStems(on root: SCNNode) {
        if root.childNode(withName: "htHKMStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHKMStems"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let st = GeometryKit3D.softGroomKitOilMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addHKMLeaves(on root: SCNNode) {
        if root.childNode(withName: "htHKMLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHKMLeaves"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let l = GeometryKit3D.softGroomKitOilMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addHKMBees(on root: SCNNode) {
        if root.childNode(withName: "htHKMBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHKMBees"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let b = GeometryKit3D.softGroomKitOilMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHKMDew(on root: SCNNode) {
        if root.childNode(withName: "htHKMDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHKMDew"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<4 {
            let d = GeometryKit3D.softGroomKitOilMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addHKMGrass(on root: SCNNode) {
        if root.childNode(withName: "htHKMGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHKMGrass"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let g = GeometryKit3D.softGroomKitOilMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addHKMButterfly(on root: SCNNode) {
        if root.childNode(withName: "htHKMButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHKMButterfly"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<2 {
            let b = GeometryKit3D.softGroomKitOilMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHKMStone(on root: SCNNode) {
        if root.childNode(withName: "htHKMStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHKMStone"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let st = GeometryKit3D.softGroomKitOilMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addHKMSoil(on root: SCNNode) {
        if root.childNode(withName: "htHKMSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHKMSoil"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softGroomKitOilMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHKMCloth(on root: SCNNode) {
        if root.childNode(withName: "htHKMCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHKMCloth"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softGroomKitOilMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHKMBase(on root: SCNNode) {
        if root.childNode(withName: "htHKMBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHKMBase"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softGroomKitOilMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHKMShadow(on root: SCNNode) {
        if root.childNode(withName: "htHKMShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHKMShadow"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softGroomKitOilMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftGroomKitOilMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}

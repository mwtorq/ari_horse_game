import SceneKit
import UIKit

/// Soft HT SoftGroomKitCurryMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftGroomKitCurryMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addHKCBlooms(on: root)
        addHKCStems(on: root)
        addHKCLeaves(on: root)
        addHKCBees(on: root)
        addHKCDew(on: root)
        addHKCGrass(on: root)
        addHKCButterfly(on: root)
        addHKCStone(on: root)
        addHKCSoil(on: root)
        addHKCCloth(on: root)
        addHKCBase(on: root)
        addHKCShadow(on: root)
        polishSoftGroomKitCurryMossCrestMaterials(on: root)
    }

    private static func addHKCBlooms(on root: SCNNode) {
        if root.childNode(withName: "htHKCBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHKCBlooms"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let b = GeometryKit3D.softGroomKitCurryMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHKCStems(on root: SCNNode) {
        if root.childNode(withName: "htHKCStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHKCStems"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let st = GeometryKit3D.softGroomKitCurryMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addHKCLeaves(on root: SCNNode) {
        if root.childNode(withName: "htHKCLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHKCLeaves"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let l = GeometryKit3D.softGroomKitCurryMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addHKCBees(on root: SCNNode) {
        if root.childNode(withName: "htHKCBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHKCBees"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let b = GeometryKit3D.softGroomKitCurryMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHKCDew(on root: SCNNode) {
        if root.childNode(withName: "htHKCDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHKCDew"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<4 {
            let d = GeometryKit3D.softGroomKitCurryMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addHKCGrass(on root: SCNNode) {
        if root.childNode(withName: "htHKCGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHKCGrass"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let g = GeometryKit3D.softGroomKitCurryMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addHKCButterfly(on root: SCNNode) {
        if root.childNode(withName: "htHKCButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHKCButterfly"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<2 {
            let b = GeometryKit3D.softGroomKitCurryMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHKCStone(on root: SCNNode) {
        if root.childNode(withName: "htHKCStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHKCStone"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let st = GeometryKit3D.softGroomKitCurryMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addHKCSoil(on root: SCNNode) {
        if root.childNode(withName: "htHKCSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHKCSoil"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softGroomKitCurryMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHKCCloth(on root: SCNNode) {
        if root.childNode(withName: "htHKCCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHKCCloth"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softGroomKitCurryMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHKCBase(on root: SCNNode) {
        if root.childNode(withName: "htHKCBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHKCBase"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softGroomKitCurryMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHKCShadow(on root: SCNNode) {
        if root.childNode(withName: "htHKCShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHKCShadow"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softGroomKitCurryMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftGroomKitCurryMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}

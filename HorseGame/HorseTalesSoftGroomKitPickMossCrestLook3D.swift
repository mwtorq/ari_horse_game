import SceneKit
import UIKit

/// Soft HT SoftGroomKitPickMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftGroomKitPickMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addHKFBlooms(on: root)
        addHKFStems(on: root)
        addHKFLeaves(on: root)
        addHKFBees(on: root)
        addHKFDew(on: root)
        addHKFGrass(on: root)
        addHKFButterfly(on: root)
        addHKFStone(on: root)
        addHKFSoil(on: root)
        addHKFCloth(on: root)
        addHKFBase(on: root)
        addHKFShadow(on: root)
        polishSoftGroomKitPickMossCrestMaterials(on: root)
    }

    private static func addHKFBlooms(on root: SCNNode) {
        if root.childNode(withName: "htHKFBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHKFBlooms"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let b = GeometryKit3D.softGroomKitPickMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHKFStems(on root: SCNNode) {
        if root.childNode(withName: "htHKFStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHKFStems"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let st = GeometryKit3D.softGroomKitPickMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addHKFLeaves(on root: SCNNode) {
        if root.childNode(withName: "htHKFLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHKFLeaves"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let l = GeometryKit3D.softGroomKitPickMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addHKFBees(on root: SCNNode) {
        if root.childNode(withName: "htHKFBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHKFBees"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let b = GeometryKit3D.softGroomKitPickMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHKFDew(on root: SCNNode) {
        if root.childNode(withName: "htHKFDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHKFDew"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<4 {
            let d = GeometryKit3D.softGroomKitPickMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addHKFGrass(on root: SCNNode) {
        if root.childNode(withName: "htHKFGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHKFGrass"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let g = GeometryKit3D.softGroomKitPickMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addHKFButterfly(on root: SCNNode) {
        if root.childNode(withName: "htHKFButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHKFButterfly"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<2 {
            let b = GeometryKit3D.softGroomKitPickMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHKFStone(on root: SCNNode) {
        if root.childNode(withName: "htHKFStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHKFStone"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let st = GeometryKit3D.softGroomKitPickMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addHKFSoil(on root: SCNNode) {
        if root.childNode(withName: "htHKFSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHKFSoil"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softGroomKitPickMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHKFCloth(on root: SCNNode) {
        if root.childNode(withName: "htHKFCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHKFCloth"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softGroomKitPickMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHKFBase(on root: SCNNode) {
        if root.childNode(withName: "htHKFBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHKFBase"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softGroomKitPickMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHKFShadow(on root: SCNNode) {
        if root.childNode(withName: "htHKFShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHKFShadow"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softGroomKitPickMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftGroomKitPickMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}

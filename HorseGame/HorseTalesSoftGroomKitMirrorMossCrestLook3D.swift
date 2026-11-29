import SceneKit
import UIKit

/// Soft HT SoftGroomKitMirrorMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftGroomKitMirrorMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addHLCBlooms(on: root)
        addHLCStems(on: root)
        addHLCLeaves(on: root)
        addHLCBees(on: root)
        addHLCDew(on: root)
        addHLCGrass(on: root)
        addHLCButterfly(on: root)
        addHLCStone(on: root)
        addHLCSoil(on: root)
        addHLCCloth(on: root)
        addHLCBase(on: root)
        addHLCShadow(on: root)
        polishSoftGroomKitMirrorMossCrestMaterials(on: root)
    }

    private static func addHLCBlooms(on root: SCNNode) {
        if root.childNode(withName: "htHLCBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHLCBlooms"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let b = GeometryKit3D.softGroomKitMirrorMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHLCStems(on root: SCNNode) {
        if root.childNode(withName: "htHLCStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHLCStems"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let st = GeometryKit3D.softGroomKitMirrorMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addHLCLeaves(on root: SCNNode) {
        if root.childNode(withName: "htHLCLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHLCLeaves"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let l = GeometryKit3D.softGroomKitMirrorMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addHLCBees(on root: SCNNode) {
        if root.childNode(withName: "htHLCBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHLCBees"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let b = GeometryKit3D.softGroomKitMirrorMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHLCDew(on root: SCNNode) {
        if root.childNode(withName: "htHLCDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHLCDew"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<4 {
            let d = GeometryKit3D.softGroomKitMirrorMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addHLCGrass(on root: SCNNode) {
        if root.childNode(withName: "htHLCGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHLCGrass"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let g = GeometryKit3D.softGroomKitMirrorMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addHLCButterfly(on root: SCNNode) {
        if root.childNode(withName: "htHLCButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHLCButterfly"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<2 {
            let b = GeometryKit3D.softGroomKitMirrorMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHLCStone(on root: SCNNode) {
        if root.childNode(withName: "htHLCStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHLCStone"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let st = GeometryKit3D.softGroomKitMirrorMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addHLCSoil(on root: SCNNode) {
        if root.childNode(withName: "htHLCSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHLCSoil"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softGroomKitMirrorMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHLCCloth(on root: SCNNode) {
        if root.childNode(withName: "htHLCCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHLCCloth"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softGroomKitMirrorMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHLCBase(on root: SCNNode) {
        if root.childNode(withName: "htHLCBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHLCBase"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softGroomKitMirrorMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHLCShadow(on root: SCNNode) {
        if root.childNode(withName: "htHLCShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHLCShadow"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softGroomKitMirrorMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftGroomKitMirrorMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}

import SceneKit
import UIKit

/// Soft HT SoftGroomKitBucketMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftGroomKitBucketMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addHKTBlooms(on: root)
        addHKTStems(on: root)
        addHKTLeaves(on: root)
        addHKTBees(on: root)
        addHKTDew(on: root)
        addHKTGrass(on: root)
        addHKTButterfly(on: root)
        addHKTStone(on: root)
        addHKTSoil(on: root)
        addHKTCloth(on: root)
        addHKTBase(on: root)
        addHKTShadow(on: root)
        polishSoftGroomKitBucketMossCrestMaterials(on: root)
    }

    private static func addHKTBlooms(on root: SCNNode) {
        if root.childNode(withName: "htHKTBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHKTBlooms"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<8 {
            let b = GeometryKit3D.softGroomKitBucketMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHKTStems(on root: SCNNode) {
        if root.childNode(withName: "htHKTStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHKTStems"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<8 {
            let st = GeometryKit3D.softGroomKitBucketMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addHKTLeaves(on root: SCNNode) {
        if root.childNode(withName: "htHKTLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHKTLeaves"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<5 {
            let l = GeometryKit3D.softGroomKitBucketMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addHKTBees(on root: SCNNode) {
        if root.childNode(withName: "htHKTBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHKTBees"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<3 {
            let b = GeometryKit3D.softGroomKitBucketMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHKTDew(on root: SCNNode) {
        if root.childNode(withName: "htHKTDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHKTDew"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<4 {
            let d = GeometryKit3D.softGroomKitBucketMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addHKTGrass(on root: SCNNode) {
        if root.childNode(withName: "htHKTGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHKTGrass"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<5 {
            let g = GeometryKit3D.softGroomKitBucketMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addHKTButterfly(on root: SCNNode) {
        if root.childNode(withName: "htHKTButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHKTButterfly"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<2 {
            let b = GeometryKit3D.softGroomKitBucketMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHKTStone(on root: SCNNode) {
        if root.childNode(withName: "htHKTStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHKTStone"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<3 {
            let st = GeometryKit3D.softGroomKitBucketMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addHKTSoil(on root: SCNNode) {
        if root.childNode(withName: "htHKTSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHKTSoil"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softGroomKitBucketMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHKTCloth(on root: SCNNode) {
        if root.childNode(withName: "htHKTCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHKTCloth"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softGroomKitBucketMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHKTBase(on root: SCNNode) {
        if root.childNode(withName: "htHKTBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHKTBase"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softGroomKitBucketMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHKTShadow(on root: SCNNode) {
        if root.childNode(withName: "htHKTShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHKTShadow"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softGroomKitBucketMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftGroomKitBucketMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}

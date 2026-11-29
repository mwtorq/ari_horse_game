import SceneKit
import UIKit

/// Soft HT SoftGroomKitSignMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftGroomKitSignMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addHLFBlooms(on: root)
        addHLFStems(on: root)
        addHLFLeaves(on: root)
        addHLFBees(on: root)
        addHLFDew(on: root)
        addHLFGrass(on: root)
        addHLFButterfly(on: root)
        addHLFStone(on: root)
        addHLFSoil(on: root)
        addHLFCloth(on: root)
        addHLFBase(on: root)
        addHLFShadow(on: root)
        polishSoftGroomKitSignMossCrestMaterials(on: root)
    }

    private static func addHLFBlooms(on root: SCNNode) {
        if root.childNode(withName: "htHLFBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHLFBlooms"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let b = GeometryKit3D.softGroomKitSignMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHLFStems(on root: SCNNode) {
        if root.childNode(withName: "htHLFStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHLFStems"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let st = GeometryKit3D.softGroomKitSignMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addHLFLeaves(on root: SCNNode) {
        if root.childNode(withName: "htHLFLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHLFLeaves"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let l = GeometryKit3D.softGroomKitSignMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addHLFBees(on root: SCNNode) {
        if root.childNode(withName: "htHLFBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHLFBees"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let b = GeometryKit3D.softGroomKitSignMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHLFDew(on root: SCNNode) {
        if root.childNode(withName: "htHLFDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHLFDew"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<4 {
            let d = GeometryKit3D.softGroomKitSignMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addHLFGrass(on root: SCNNode) {
        if root.childNode(withName: "htHLFGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHLFGrass"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let g = GeometryKit3D.softGroomKitSignMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addHLFButterfly(on root: SCNNode) {
        if root.childNode(withName: "htHLFButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHLFButterfly"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<2 {
            let b = GeometryKit3D.softGroomKitSignMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHLFStone(on root: SCNNode) {
        if root.childNode(withName: "htHLFStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHLFStone"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let st = GeometryKit3D.softGroomKitSignMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addHLFSoil(on root: SCNNode) {
        if root.childNode(withName: "htHLFSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHLFSoil"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softGroomKitSignMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHLFCloth(on root: SCNNode) {
        if root.childNode(withName: "htHLFCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHLFCloth"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softGroomKitSignMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHLFBase(on root: SCNNode) {
        if root.childNode(withName: "htHLFBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHLFBase"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softGroomKitSignMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHLFShadow(on root: SCNNode) {
        if root.childNode(withName: "htHLFShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHLFShadow"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softGroomKitSignMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftGroomKitSignMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}

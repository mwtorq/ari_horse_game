import SceneKit
import UIKit

/// Soft HT SoftGroomKitClipperMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftGroomKitClipperMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addHKPBlooms(on: root)
        addHKPStems(on: root)
        addHKPLeaves(on: root)
        addHKPBees(on: root)
        addHKPDew(on: root)
        addHKPGrass(on: root)
        addHKPButterfly(on: root)
        addHKPStone(on: root)
        addHKPSoil(on: root)
        addHKPCloth(on: root)
        addHKPBase(on: root)
        addHKPShadow(on: root)
        polishSoftGroomKitClipperMossCrestMaterials(on: root)
    }

    private static func addHKPBlooms(on root: SCNNode) {
        if root.childNode(withName: "htHKPBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHKPBlooms"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let b = GeometryKit3D.softGroomKitClipperMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHKPStems(on root: SCNNode) {
        if root.childNode(withName: "htHKPStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHKPStems"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let st = GeometryKit3D.softGroomKitClipperMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addHKPLeaves(on root: SCNNode) {
        if root.childNode(withName: "htHKPLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHKPLeaves"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let l = GeometryKit3D.softGroomKitClipperMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addHKPBees(on root: SCNNode) {
        if root.childNode(withName: "htHKPBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHKPBees"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let b = GeometryKit3D.softGroomKitClipperMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHKPDew(on root: SCNNode) {
        if root.childNode(withName: "htHKPDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHKPDew"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<4 {
            let d = GeometryKit3D.softGroomKitClipperMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addHKPGrass(on root: SCNNode) {
        if root.childNode(withName: "htHKPGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHKPGrass"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let g = GeometryKit3D.softGroomKitClipperMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addHKPButterfly(on root: SCNNode) {
        if root.childNode(withName: "htHKPButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHKPButterfly"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<2 {
            let b = GeometryKit3D.softGroomKitClipperMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHKPStone(on root: SCNNode) {
        if root.childNode(withName: "htHKPStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHKPStone"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let st = GeometryKit3D.softGroomKitClipperMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addHKPSoil(on root: SCNNode) {
        if root.childNode(withName: "htHKPSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHKPSoil"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softGroomKitClipperMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHKPCloth(on root: SCNNode) {
        if root.childNode(withName: "htHKPCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHKPCloth"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softGroomKitClipperMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHKPBase(on root: SCNNode) {
        if root.childNode(withName: "htHKPBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHKPBase"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softGroomKitClipperMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHKPShadow(on root: SCNNode) {
        if root.childNode(withName: "htHKPShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHKPShadow"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softGroomKitClipperMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftGroomKitClipperMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}

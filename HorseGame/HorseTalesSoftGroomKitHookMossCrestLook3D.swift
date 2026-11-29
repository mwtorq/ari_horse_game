import SceneKit
import UIKit

/// Soft HT SoftGroomKitHookMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftGroomKitHookMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addHKVBlooms(on: root)
        addHKVStems(on: root)
        addHKVLeaves(on: root)
        addHKVBees(on: root)
        addHKVDew(on: root)
        addHKVGrass(on: root)
        addHKVButterfly(on: root)
        addHKVStone(on: root)
        addHKVSoil(on: root)
        addHKVCloth(on: root)
        addHKVBase(on: root)
        addHKVShadow(on: root)
        polishSoftGroomKitHookMossCrestMaterials(on: root)
    }

    private static func addHKVBlooms(on root: SCNNode) {
        if root.childNode(withName: "htHKVBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHKVBlooms"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let b = GeometryKit3D.softGroomKitHookMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHKVStems(on root: SCNNode) {
        if root.childNode(withName: "htHKVStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHKVStems"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let st = GeometryKit3D.softGroomKitHookMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addHKVLeaves(on root: SCNNode) {
        if root.childNode(withName: "htHKVLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHKVLeaves"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let l = GeometryKit3D.softGroomKitHookMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addHKVBees(on root: SCNNode) {
        if root.childNode(withName: "htHKVBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHKVBees"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let b = GeometryKit3D.softGroomKitHookMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHKVDew(on root: SCNNode) {
        if root.childNode(withName: "htHKVDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHKVDew"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<4 {
            let d = GeometryKit3D.softGroomKitHookMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addHKVGrass(on root: SCNNode) {
        if root.childNode(withName: "htHKVGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHKVGrass"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let g = GeometryKit3D.softGroomKitHookMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addHKVButterfly(on root: SCNNode) {
        if root.childNode(withName: "htHKVButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHKVButterfly"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<2 {
            let b = GeometryKit3D.softGroomKitHookMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHKVStone(on root: SCNNode) {
        if root.childNode(withName: "htHKVStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHKVStone"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let st = GeometryKit3D.softGroomKitHookMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addHKVSoil(on root: SCNNode) {
        if root.childNode(withName: "htHKVSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHKVSoil"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softGroomKitHookMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHKVCloth(on root: SCNNode) {
        if root.childNode(withName: "htHKVCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHKVCloth"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softGroomKitHookMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHKVBase(on root: SCNNode) {
        if root.childNode(withName: "htHKVBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHKVBase"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softGroomKitHookMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHKVShadow(on root: SCNNode) {
        if root.childNode(withName: "htHKVShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHKVShadow"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softGroomKitHookMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftGroomKitHookMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}

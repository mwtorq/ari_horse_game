import SceneKit
import UIKit

/// Soft HT SoftGroomKitBrushMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftGroomKitBrushMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addHKABlooms(on: root)
        addHKAStems(on: root)
        addHKALeaves(on: root)
        addHKABees(on: root)
        addHKADew(on: root)
        addHKAGrass(on: root)
        addHKAButterfly(on: root)
        addHKAStone(on: root)
        addHKASoil(on: root)
        addHKACloth(on: root)
        addHKABase(on: root)
        addHKAShadow(on: root)
        polishSoftGroomKitBrushMossCrestMaterials(on: root)
    }

    private static func addHKABlooms(on root: SCNNode) {
        if root.childNode(withName: "htHKABlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHKABlooms"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let b = GeometryKit3D.softGroomKitBrushMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHKAStems(on root: SCNNode) {
        if root.childNode(withName: "htHKAStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHKAStems"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let st = GeometryKit3D.softGroomKitBrushMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addHKALeaves(on root: SCNNode) {
        if root.childNode(withName: "htHKALeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHKALeaves"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let l = GeometryKit3D.softGroomKitBrushMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addHKABees(on root: SCNNode) {
        if root.childNode(withName: "htHKABees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHKABees"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let b = GeometryKit3D.softGroomKitBrushMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHKADew(on root: SCNNode) {
        if root.childNode(withName: "htHKADew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHKADew"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<4 {
            let d = GeometryKit3D.softGroomKitBrushMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addHKAGrass(on root: SCNNode) {
        if root.childNode(withName: "htHKAGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHKAGrass"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let g = GeometryKit3D.softGroomKitBrushMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addHKAButterfly(on root: SCNNode) {
        if root.childNode(withName: "htHKAButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHKAButterfly"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<2 {
            let b = GeometryKit3D.softGroomKitBrushMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHKAStone(on root: SCNNode) {
        if root.childNode(withName: "htHKAStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHKAStone"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let st = GeometryKit3D.softGroomKitBrushMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addHKASoil(on root: SCNNode) {
        if root.childNode(withName: "htHKASoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHKASoil"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softGroomKitBrushMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHKACloth(on root: SCNNode) {
        if root.childNode(withName: "htHKACloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHKACloth"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softGroomKitBrushMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHKABase(on root: SCNNode) {
        if root.childNode(withName: "htHKABase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHKABase"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softGroomKitBrushMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHKAShadow(on root: SCNNode) {
        if root.childNode(withName: "htHKAShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHKAShadow"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softGroomKitBrushMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftGroomKitBrushMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}

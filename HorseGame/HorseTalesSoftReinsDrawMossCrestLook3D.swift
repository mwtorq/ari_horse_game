import SceneKit
import UIKit

/// Soft HT SoftReinsDrawMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftReinsDrawMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addFJABlooms(on: root)
        addFJAStems(on: root)
        addFJALeaves(on: root)
        addFJABees(on: root)
        addFJADew(on: root)
        addFJAGrass(on: root)
        addFJAButterfly(on: root)
        addFJAStone(on: root)
        addFJASoil(on: root)
        addFJACloth(on: root)
        addFJABase(on: root)
        addFJAShadow(on: root)
        polishSoftReinsDrawMossCrestMaterials(on: root)
    }

    private static func addFJABlooms(on root: SCNNode) {
        if root.childNode(withName: "htFJABlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFJABlooms"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let b = GeometryKit3D.softReinsDrawMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFJAStems(on root: SCNNode) {
        if root.childNode(withName: "htFJAStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFJAStems"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let st = GeometryKit3D.softReinsDrawMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addFJALeaves(on root: SCNNode) {
        if root.childNode(withName: "htFJALeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFJALeaves"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let l = GeometryKit3D.softReinsDrawMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addFJABees(on root: SCNNode) {
        if root.childNode(withName: "htFJABees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFJABees"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let b = GeometryKit3D.softReinsDrawMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFJADew(on root: SCNNode) {
        if root.childNode(withName: "htFJADew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFJADew"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<4 {
            let d = GeometryKit3D.softReinsDrawMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addFJAGrass(on root: SCNNode) {
        if root.childNode(withName: "htFJAGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFJAGrass"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let g = GeometryKit3D.softReinsDrawMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addFJAButterfly(on root: SCNNode) {
        if root.childNode(withName: "htFJAButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFJAButterfly"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<2 {
            let b = GeometryKit3D.softReinsDrawMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFJAStone(on root: SCNNode) {
        if root.childNode(withName: "htFJAStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFJAStone"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let st = GeometryKit3D.softReinsDrawMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addFJASoil(on root: SCNNode) {
        if root.childNode(withName: "htFJASoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFJASoil"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softReinsDrawMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFJACloth(on root: SCNNode) {
        if root.childNode(withName: "htFJACloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFJACloth"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softReinsDrawMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFJABase(on root: SCNNode) {
        if root.childNode(withName: "htFJABase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFJABase"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softReinsDrawMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFJAShadow(on root: SCNNode) {
        if root.childNode(withName: "htFJAShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFJAShadow"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softReinsDrawMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftReinsDrawMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}

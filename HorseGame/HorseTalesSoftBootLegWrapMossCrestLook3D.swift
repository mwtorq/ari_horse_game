import SceneKit
import UIKit

/// Soft HT SoftBootLegWrapMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftBootLegWrapMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addHTABlooms(on: root)
        addHTAStems(on: root)
        addHTALeaves(on: root)
        addHTABees(on: root)
        addHTADew(on: root)
        addHTAGrass(on: root)
        addHTAButterfly(on: root)
        addHTAStone(on: root)
        addHTASoil(on: root)
        addHTACloth(on: root)
        addHTABase(on: root)
        addHTAShadow(on: root)
        polishSoftBootLegWrapMossCrestMaterials(on: root)
    }

    private static func addHTABlooms(on root: SCNNode) {
        if root.childNode(withName: "htHTABlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHTABlooms"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let b = GeometryKit3D.softBootLegWrapMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHTAStems(on root: SCNNode) {
        if root.childNode(withName: "htHTAStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHTAStems"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let st = GeometryKit3D.softBootLegWrapMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addHTALeaves(on root: SCNNode) {
        if root.childNode(withName: "htHTALeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHTALeaves"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let l = GeometryKit3D.softBootLegWrapMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addHTABees(on root: SCNNode) {
        if root.childNode(withName: "htHTABees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHTABees"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let b = GeometryKit3D.softBootLegWrapMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHTADew(on root: SCNNode) {
        if root.childNode(withName: "htHTADew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHTADew"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<4 {
            let d = GeometryKit3D.softBootLegWrapMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addHTAGrass(on root: SCNNode) {
        if root.childNode(withName: "htHTAGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHTAGrass"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let g = GeometryKit3D.softBootLegWrapMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addHTAButterfly(on root: SCNNode) {
        if root.childNode(withName: "htHTAButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHTAButterfly"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<2 {
            let b = GeometryKit3D.softBootLegWrapMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHTAStone(on root: SCNNode) {
        if root.childNode(withName: "htHTAStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHTAStone"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let st = GeometryKit3D.softBootLegWrapMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addHTASoil(on root: SCNNode) {
        if root.childNode(withName: "htHTASoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHTASoil"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softBootLegWrapMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHTACloth(on root: SCNNode) {
        if root.childNode(withName: "htHTACloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHTACloth"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softBootLegWrapMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHTABase(on root: SCNNode) {
        if root.childNode(withName: "htHTABase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHTABase"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softBootLegWrapMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHTAShadow(on root: SCNNode) {
        if root.childNode(withName: "htHTAShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHTAShadow"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softBootLegWrapMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftBootLegWrapMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}

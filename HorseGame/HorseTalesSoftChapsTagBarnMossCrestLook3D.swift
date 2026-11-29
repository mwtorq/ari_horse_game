import SceneKit
import UIKit

/// Soft HT SoftChapsTagBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftChapsTagBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addIGVBlooms(on: root)
        addIGVStems(on: root)
        addIGVLeaves(on: root)
        addIGVBees(on: root)
        addIGVDew(on: root)
        addIGVGrass(on: root)
        addIGVButterfly(on: root)
        addIGVStone(on: root)
        addIGVSoil(on: root)
        addIGVCloth(on: root)
        addIGVBase(on: root)
        addIGVShadow(on: root)
        polishSoftChapsTagBarnMossCrestMaterials(on: root)
    }

    private static func addIGVBlooms(on root: SCNNode) {
        if root.childNode(withName: "htIGVBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIGVBlooms"
        let p = WorldCoords3D.place(.house)
        for i in 0..<8 {
            let b = GeometryKit3D.softChapsTagBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addIGVStems(on root: SCNNode) {
        if root.childNode(withName: "htIGVStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIGVStems"
        let p = WorldCoords3D.place(.house)
        for i in 0..<8 {
            let st = GeometryKit3D.softChapsTagBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addIGVLeaves(on root: SCNNode) {
        if root.childNode(withName: "htIGVLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIGVLeaves"
        let p = WorldCoords3D.place(.house)
        for i in 0..<5 {
            let l = GeometryKit3D.softChapsTagBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addIGVBees(on root: SCNNode) {
        if root.childNode(withName: "htIGVBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIGVBees"
        let p = WorldCoords3D.place(.house)
        for i in 0..<3 {
            let b = GeometryKit3D.softChapsTagBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addIGVDew(on root: SCNNode) {
        if root.childNode(withName: "htIGVDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIGVDew"
        let p = WorldCoords3D.place(.house)
        for i in 0..<4 {
            let d = GeometryKit3D.softChapsTagBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addIGVGrass(on root: SCNNode) {
        if root.childNode(withName: "htIGVGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIGVGrass"
        let p = WorldCoords3D.place(.house)
        for i in 0..<5 {
            let g = GeometryKit3D.softChapsTagBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addIGVButterfly(on root: SCNNode) {
        if root.childNode(withName: "htIGVButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIGVButterfly"
        let p = WorldCoords3D.place(.house)
        for i in 0..<2 {
            let b = GeometryKit3D.softChapsTagBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addIGVStone(on root: SCNNode) {
        if root.childNode(withName: "htIGVStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIGVStone"
        let p = WorldCoords3D.place(.house)
        for i in 0..<3 {
            let st = GeometryKit3D.softChapsTagBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addIGVSoil(on root: SCNNode) {
        if root.childNode(withName: "htIGVSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIGVSoil"
        let p = WorldCoords3D.place(.house)
        let n = GeometryKit3D.softChapsTagBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addIGVCloth(on root: SCNNode) {
        if root.childNode(withName: "htIGVCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIGVCloth"
        let p = WorldCoords3D.place(.house)
        let n = GeometryKit3D.softChapsTagBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addIGVBase(on root: SCNNode) {
        if root.childNode(withName: "htIGVBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIGVBase"
        let p = WorldCoords3D.place(.house)
        let n = GeometryKit3D.softChapsTagBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addIGVShadow(on root: SCNNode) {
        if root.childNode(withName: "htIGVShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIGVShadow"
        let p = WorldCoords3D.place(.house)
        let n = GeometryKit3D.softChapsTagBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftChapsTagBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}

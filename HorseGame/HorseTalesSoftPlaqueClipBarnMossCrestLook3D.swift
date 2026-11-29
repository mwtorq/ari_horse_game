import SceneKit
import UIKit

/// Soft HT SoftPlaqueClipBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftPlaqueClipBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addIYLBlooms(on: root)
        addIYLStems(on: root)
        addIYLLeaves(on: root)
        addIYLBees(on: root)
        addIYLDew(on: root)
        addIYLGrass(on: root)
        addIYLButterfly(on: root)
        addIYLStone(on: root)
        addIYLSoil(on: root)
        addIYLCloth(on: root)
        addIYLBase(on: root)
        addIYLShadow(on: root)
        polishSoftPlaqueClipBarnMossCrestMaterials(on: root)
    }

    private static func addIYLBlooms(on root: SCNNode) {
        if root.childNode(withName: "htIYLBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIYLBlooms"
        let p = WorldCoords3D.place(.house)
        for i in 0..<8 {
            let b = GeometryKit3D.softPlaqueClipBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addIYLStems(on root: SCNNode) {
        if root.childNode(withName: "htIYLStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIYLStems"
        let p = WorldCoords3D.place(.house)
        for i in 0..<8 {
            let st = GeometryKit3D.softPlaqueClipBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addIYLLeaves(on root: SCNNode) {
        if root.childNode(withName: "htIYLLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIYLLeaves"
        let p = WorldCoords3D.place(.house)
        for i in 0..<5 {
            let l = GeometryKit3D.softPlaqueClipBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addIYLBees(on root: SCNNode) {
        if root.childNode(withName: "htIYLBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIYLBees"
        let p = WorldCoords3D.place(.house)
        for i in 0..<3 {
            let b = GeometryKit3D.softPlaqueClipBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addIYLDew(on root: SCNNode) {
        if root.childNode(withName: "htIYLDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIYLDew"
        let p = WorldCoords3D.place(.house)
        for i in 0..<4 {
            let d = GeometryKit3D.softPlaqueClipBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addIYLGrass(on root: SCNNode) {
        if root.childNode(withName: "htIYLGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIYLGrass"
        let p = WorldCoords3D.place(.house)
        for i in 0..<5 {
            let g = GeometryKit3D.softPlaqueClipBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addIYLButterfly(on root: SCNNode) {
        if root.childNode(withName: "htIYLButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIYLButterfly"
        let p = WorldCoords3D.place(.house)
        for i in 0..<2 {
            let b = GeometryKit3D.softPlaqueClipBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addIYLStone(on root: SCNNode) {
        if root.childNode(withName: "htIYLStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIYLStone"
        let p = WorldCoords3D.place(.house)
        for i in 0..<3 {
            let st = GeometryKit3D.softPlaqueClipBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addIYLSoil(on root: SCNNode) {
        if root.childNode(withName: "htIYLSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIYLSoil"
        let p = WorldCoords3D.place(.house)
        let n = GeometryKit3D.softPlaqueClipBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addIYLCloth(on root: SCNNode) {
        if root.childNode(withName: "htIYLCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIYLCloth"
        let p = WorldCoords3D.place(.house)
        let n = GeometryKit3D.softPlaqueClipBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addIYLBase(on root: SCNNode) {
        if root.childNode(withName: "htIYLBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIYLBase"
        let p = WorldCoords3D.place(.house)
        let n = GeometryKit3D.softPlaqueClipBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addIYLShadow(on root: SCNNode) {
        if root.childNode(withName: "htIYLShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIYLShadow"
        let p = WorldCoords3D.place(.house)
        let n = GeometryKit3D.softPlaqueClipBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftPlaqueClipBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}

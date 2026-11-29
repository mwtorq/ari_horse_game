import SceneKit
import UIKit

/// Soft HT SoftSwedishOxerMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftSwedishOxerMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addFNVBlooms(on: root)
        addFNVStems(on: root)
        addFNVLeaves(on: root)
        addFNVBees(on: root)
        addFNVDew(on: root)
        addFNVGrass(on: root)
        addFNVButterfly(on: root)
        addFNVStone(on: root)
        addFNVSoil(on: root)
        addFNVCloth(on: root)
        addFNVBase(on: root)
        addFNVShadow(on: root)
        polishSoftSwedishOxerMossCrestMaterials(on: root)
    }

    private static func addFNVBlooms(on root: SCNNode) {
        if root.childNode(withName: "htFNVBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFNVBlooms"
        let p = WorldCoords3D.place(.house)
        for i in 0..<8 {
            let b = GeometryKit3D.softSwedishOxerMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFNVStems(on root: SCNNode) {
        if root.childNode(withName: "htFNVStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFNVStems"
        let p = WorldCoords3D.place(.house)
        for i in 0..<8 {
            let st = GeometryKit3D.softSwedishOxerMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addFNVLeaves(on root: SCNNode) {
        if root.childNode(withName: "htFNVLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFNVLeaves"
        let p = WorldCoords3D.place(.house)
        for i in 0..<5 {
            let l = GeometryKit3D.softSwedishOxerMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addFNVBees(on root: SCNNode) {
        if root.childNode(withName: "htFNVBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFNVBees"
        let p = WorldCoords3D.place(.house)
        for i in 0..<3 {
            let b = GeometryKit3D.softSwedishOxerMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFNVDew(on root: SCNNode) {
        if root.childNode(withName: "htFNVDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFNVDew"
        let p = WorldCoords3D.place(.house)
        for i in 0..<4 {
            let d = GeometryKit3D.softSwedishOxerMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addFNVGrass(on root: SCNNode) {
        if root.childNode(withName: "htFNVGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFNVGrass"
        let p = WorldCoords3D.place(.house)
        for i in 0..<5 {
            let g = GeometryKit3D.softSwedishOxerMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addFNVButterfly(on root: SCNNode) {
        if root.childNode(withName: "htFNVButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFNVButterfly"
        let p = WorldCoords3D.place(.house)
        for i in 0..<2 {
            let b = GeometryKit3D.softSwedishOxerMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFNVStone(on root: SCNNode) {
        if root.childNode(withName: "htFNVStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFNVStone"
        let p = WorldCoords3D.place(.house)
        for i in 0..<3 {
            let st = GeometryKit3D.softSwedishOxerMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addFNVSoil(on root: SCNNode) {
        if root.childNode(withName: "htFNVSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFNVSoil"
        let p = WorldCoords3D.place(.house)
        let n = GeometryKit3D.softSwedishOxerMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFNVCloth(on root: SCNNode) {
        if root.childNode(withName: "htFNVCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFNVCloth"
        let p = WorldCoords3D.place(.house)
        let n = GeometryKit3D.softSwedishOxerMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFNVBase(on root: SCNNode) {
        if root.childNode(withName: "htFNVBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFNVBase"
        let p = WorldCoords3D.place(.house)
        let n = GeometryKit3D.softSwedishOxerMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFNVShadow(on root: SCNNode) {
        if root.childNode(withName: "htFNVShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFNVShadow"
        let p = WorldCoords3D.place(.house)
        let n = GeometryKit3D.softSwedishOxerMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftSwedishOxerMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}

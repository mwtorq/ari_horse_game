import SceneKit
import UIKit

/// Soft HT SoftHelmetBagBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftHelmetBagBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addICVBlooms(on: root)
        addICVStems(on: root)
        addICVLeaves(on: root)
        addICVBees(on: root)
        addICVDew(on: root)
        addICVGrass(on: root)
        addICVButterfly(on: root)
        addICVStone(on: root)
        addICVSoil(on: root)
        addICVCloth(on: root)
        addICVBase(on: root)
        addICVShadow(on: root)
        polishSoftHelmetBagBarnMossCrestMaterials(on: root)
    }

    private static func addICVBlooms(on root: SCNNode) {
        if root.childNode(withName: "htICVBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htICVBlooms"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<8 {
            let b = GeometryKit3D.softHelmetBagBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addICVStems(on root: SCNNode) {
        if root.childNode(withName: "htICVStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htICVStems"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<8 {
            let st = GeometryKit3D.softHelmetBagBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addICVLeaves(on root: SCNNode) {
        if root.childNode(withName: "htICVLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htICVLeaves"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<5 {
            let l = GeometryKit3D.softHelmetBagBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addICVBees(on root: SCNNode) {
        if root.childNode(withName: "htICVBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htICVBees"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<3 {
            let b = GeometryKit3D.softHelmetBagBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addICVDew(on root: SCNNode) {
        if root.childNode(withName: "htICVDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htICVDew"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<4 {
            let d = GeometryKit3D.softHelmetBagBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addICVGrass(on root: SCNNode) {
        if root.childNode(withName: "htICVGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htICVGrass"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<5 {
            let g = GeometryKit3D.softHelmetBagBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addICVButterfly(on root: SCNNode) {
        if root.childNode(withName: "htICVButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htICVButterfly"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<2 {
            let b = GeometryKit3D.softHelmetBagBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addICVStone(on root: SCNNode) {
        if root.childNode(withName: "htICVStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htICVStone"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<3 {
            let st = GeometryKit3D.softHelmetBagBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addICVSoil(on root: SCNNode) {
        if root.childNode(withName: "htICVSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htICVSoil"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softHelmetBagBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addICVCloth(on root: SCNNode) {
        if root.childNode(withName: "htICVCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htICVCloth"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softHelmetBagBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addICVBase(on root: SCNNode) {
        if root.childNode(withName: "htICVBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htICVBase"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softHelmetBagBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addICVShadow(on root: SCNNode) {
        if root.childNode(withName: "htICVShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htICVShadow"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softHelmetBagBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftHelmetBagBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}

import SceneKit
import UIKit

/// Soft HT SoftChapsPairBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftChapsPairBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addIHCBlooms(on: root)
        addIHCStems(on: root)
        addIHCLeaves(on: root)
        addIHCBees(on: root)
        addIHCDew(on: root)
        addIHCGrass(on: root)
        addIHCButterfly(on: root)
        addIHCStone(on: root)
        addIHCSoil(on: root)
        addIHCCloth(on: root)
        addIHCBase(on: root)
        addIHCShadow(on: root)
        polishSoftChapsPairBarnMossCrestMaterials(on: root)
    }

    private static func addIHCBlooms(on root: SCNNode) {
        if root.childNode(withName: "htIHCBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIHCBlooms"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let b = GeometryKit3D.softChapsPairBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addIHCStems(on root: SCNNode) {
        if root.childNode(withName: "htIHCStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIHCStems"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let st = GeometryKit3D.softChapsPairBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addIHCLeaves(on root: SCNNode) {
        if root.childNode(withName: "htIHCLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIHCLeaves"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let l = GeometryKit3D.softChapsPairBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addIHCBees(on root: SCNNode) {
        if root.childNode(withName: "htIHCBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIHCBees"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let b = GeometryKit3D.softChapsPairBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addIHCDew(on root: SCNNode) {
        if root.childNode(withName: "htIHCDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIHCDew"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<4 {
            let d = GeometryKit3D.softChapsPairBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addIHCGrass(on root: SCNNode) {
        if root.childNode(withName: "htIHCGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIHCGrass"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let g = GeometryKit3D.softChapsPairBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addIHCButterfly(on root: SCNNode) {
        if root.childNode(withName: "htIHCButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIHCButterfly"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<2 {
            let b = GeometryKit3D.softChapsPairBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addIHCStone(on root: SCNNode) {
        if root.childNode(withName: "htIHCStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIHCStone"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let st = GeometryKit3D.softChapsPairBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addIHCSoil(on root: SCNNode) {
        if root.childNode(withName: "htIHCSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIHCSoil"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softChapsPairBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addIHCCloth(on root: SCNNode) {
        if root.childNode(withName: "htIHCCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIHCCloth"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softChapsPairBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addIHCBase(on root: SCNNode) {
        if root.childNode(withName: "htIHCBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIHCBase"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softChapsPairBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addIHCShadow(on root: SCNNode) {
        if root.childNode(withName: "htIHCShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIHCShadow"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softChapsPairBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftChapsPairBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}

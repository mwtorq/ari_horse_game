import SceneKit
import UIKit

/// Soft HT SoftNeedleFitBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftNeedleFitBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addKCSBlooms(on: root)
        addKCSStems(on: root)
        addKCSLeaves(on: root)
        addKCSBees(on: root)
        addKCSDew(on: root)
        addKCSGrass(on: root)
        addKCSButterfly(on: root)
        addKCSStone(on: root)
        addKCSSoil(on: root)
        addKCSCloth(on: root)
        addKCSBase(on: root)
        addKCSShadow(on: root)
        polishSoftNeedleFitBarnMossCrestMaterials(on: root)
    }

    private static func addKCSBlooms(on root: SCNNode) {
        if root.childNode(withName: "htKCSBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKCSBlooms"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let b = GeometryKit3D.softNeedleFitBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addKCSStems(on root: SCNNode) {
        if root.childNode(withName: "htKCSStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKCSStems"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let st = GeometryKit3D.softNeedleFitBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addKCSLeaves(on root: SCNNode) {
        if root.childNode(withName: "htKCSLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKCSLeaves"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let l = GeometryKit3D.softNeedleFitBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addKCSBees(on root: SCNNode) {
        if root.childNode(withName: "htKCSBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKCSBees"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let b = GeometryKit3D.softNeedleFitBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addKCSDew(on root: SCNNode) {
        if root.childNode(withName: "htKCSDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKCSDew"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<4 {
            let d = GeometryKit3D.softNeedleFitBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addKCSGrass(on root: SCNNode) {
        if root.childNode(withName: "htKCSGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKCSGrass"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let g = GeometryKit3D.softNeedleFitBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addKCSButterfly(on root: SCNNode) {
        if root.childNode(withName: "htKCSButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKCSButterfly"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<2 {
            let b = GeometryKit3D.softNeedleFitBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addKCSStone(on root: SCNNode) {
        if root.childNode(withName: "htKCSStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKCSStone"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let st = GeometryKit3D.softNeedleFitBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addKCSSoil(on root: SCNNode) {
        if root.childNode(withName: "htKCSSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKCSSoil"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softNeedleFitBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addKCSCloth(on root: SCNNode) {
        if root.childNode(withName: "htKCSCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKCSCloth"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softNeedleFitBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addKCSBase(on root: SCNNode) {
        if root.childNode(withName: "htKCSBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKCSBase"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softNeedleFitBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addKCSShadow(on root: SCNNode) {
        if root.childNode(withName: "htKCSShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKCSShadow"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softNeedleFitBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftNeedleFitBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}

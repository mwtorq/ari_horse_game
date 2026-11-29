import SceneKit
import UIKit

/// Soft HT SoftMetalCurryBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftMetalCurryBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addFFSBlooms(on: root)
        addFFSStems(on: root)
        addFFSLeaves(on: root)
        addFFSBees(on: root)
        addFFSDew(on: root)
        addFFSGrass(on: root)
        addFFSButterfly(on: root)
        addFFSStone(on: root)
        addFFSSoil(on: root)
        addFFSCloth(on: root)
        addFFSBase(on: root)
        addFFSShadow(on: root)
        polishSoftMetalCurryBarnMossCrestMaterials(on: root)
    }

    private static func addFFSBlooms(on root: SCNNode) {
        if root.childNode(withName: "htFFSBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFFSBlooms"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let b = GeometryKit3D.softMetalCurryBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFFSStems(on root: SCNNode) {
        if root.childNode(withName: "htFFSStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFFSStems"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let st = GeometryKit3D.softMetalCurryBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addFFSLeaves(on root: SCNNode) {
        if root.childNode(withName: "htFFSLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFFSLeaves"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let l = GeometryKit3D.softMetalCurryBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addFFSBees(on root: SCNNode) {
        if root.childNode(withName: "htFFSBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFFSBees"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let b = GeometryKit3D.softMetalCurryBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFFSDew(on root: SCNNode) {
        if root.childNode(withName: "htFFSDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFFSDew"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<4 {
            let d = GeometryKit3D.softMetalCurryBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addFFSGrass(on root: SCNNode) {
        if root.childNode(withName: "htFFSGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFFSGrass"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let g = GeometryKit3D.softMetalCurryBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addFFSButterfly(on root: SCNNode) {
        if root.childNode(withName: "htFFSButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFFSButterfly"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<2 {
            let b = GeometryKit3D.softMetalCurryBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFFSStone(on root: SCNNode) {
        if root.childNode(withName: "htFFSStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFFSStone"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let st = GeometryKit3D.softMetalCurryBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addFFSSoil(on root: SCNNode) {
        if root.childNode(withName: "htFFSSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFFSSoil"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softMetalCurryBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFFSCloth(on root: SCNNode) {
        if root.childNode(withName: "htFFSCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFFSCloth"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softMetalCurryBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFFSBase(on root: SCNNode) {
        if root.childNode(withName: "htFFSBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFFSBase"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softMetalCurryBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFFSShadow(on root: SCNNode) {
        if root.childNode(withName: "htFFSShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFFSShadow"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softMetalCurryBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftMetalCurryBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}

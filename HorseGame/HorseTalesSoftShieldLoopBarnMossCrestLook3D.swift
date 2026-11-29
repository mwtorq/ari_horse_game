import SceneKit
import UIKit

/// Soft HT SoftShieldLoopBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftShieldLoopBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addJPSBlooms(on: root)
        addJPSStems(on: root)
        addJPSLeaves(on: root)
        addJPSBees(on: root)
        addJPSDew(on: root)
        addJPSGrass(on: root)
        addJPSButterfly(on: root)
        addJPSStone(on: root)
        addJPSSoil(on: root)
        addJPSCloth(on: root)
        addJPSBase(on: root)
        addJPSShadow(on: root)
        polishSoftShieldLoopBarnMossCrestMaterials(on: root)
    }

    private static func addJPSBlooms(on root: SCNNode) {
        if root.childNode(withName: "htJPSBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJPSBlooms"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let b = GeometryKit3D.softShieldLoopBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJPSStems(on root: SCNNode) {
        if root.childNode(withName: "htJPSStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJPSStems"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let st = GeometryKit3D.softShieldLoopBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addJPSLeaves(on root: SCNNode) {
        if root.childNode(withName: "htJPSLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJPSLeaves"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let l = GeometryKit3D.softShieldLoopBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addJPSBees(on root: SCNNode) {
        if root.childNode(withName: "htJPSBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJPSBees"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let b = GeometryKit3D.softShieldLoopBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJPSDew(on root: SCNNode) {
        if root.childNode(withName: "htJPSDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJPSDew"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<4 {
            let d = GeometryKit3D.softShieldLoopBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addJPSGrass(on root: SCNNode) {
        if root.childNode(withName: "htJPSGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJPSGrass"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let g = GeometryKit3D.softShieldLoopBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addJPSButterfly(on root: SCNNode) {
        if root.childNode(withName: "htJPSButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJPSButterfly"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<2 {
            let b = GeometryKit3D.softShieldLoopBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJPSStone(on root: SCNNode) {
        if root.childNode(withName: "htJPSStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJPSStone"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let st = GeometryKit3D.softShieldLoopBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addJPSSoil(on root: SCNNode) {
        if root.childNode(withName: "htJPSSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJPSSoil"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softShieldLoopBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJPSCloth(on root: SCNNode) {
        if root.childNode(withName: "htJPSCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJPSCloth"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softShieldLoopBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJPSBase(on root: SCNNode) {
        if root.childNode(withName: "htJPSBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJPSBase"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softShieldLoopBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJPSShadow(on root: SCNNode) {
        if root.childNode(withName: "htJPSShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJPSShadow"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softShieldLoopBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftShieldLoopBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}

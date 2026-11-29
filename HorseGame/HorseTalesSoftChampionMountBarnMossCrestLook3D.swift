import SceneKit
import UIKit

/// Soft HT SoftChampionMountBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftChampionMountBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addJCCBlooms(on: root)
        addJCCStems(on: root)
        addJCCLeaves(on: root)
        addJCCBees(on: root)
        addJCCDew(on: root)
        addJCCGrass(on: root)
        addJCCButterfly(on: root)
        addJCCStone(on: root)
        addJCCSoil(on: root)
        addJCCCloth(on: root)
        addJCCBase(on: root)
        addJCCShadow(on: root)
        polishSoftChampionMountBarnMossCrestMaterials(on: root)
    }

    private static func addJCCBlooms(on root: SCNNode) {
        if root.childNode(withName: "htJCCBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJCCBlooms"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<8 {
            let b = GeometryKit3D.softChampionMountBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJCCStems(on root: SCNNode) {
        if root.childNode(withName: "htJCCStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJCCStems"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<8 {
            let st = GeometryKit3D.softChampionMountBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addJCCLeaves(on root: SCNNode) {
        if root.childNode(withName: "htJCCLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJCCLeaves"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<5 {
            let l = GeometryKit3D.softChampionMountBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addJCCBees(on root: SCNNode) {
        if root.childNode(withName: "htJCCBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJCCBees"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<3 {
            let b = GeometryKit3D.softChampionMountBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJCCDew(on root: SCNNode) {
        if root.childNode(withName: "htJCCDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJCCDew"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<4 {
            let d = GeometryKit3D.softChampionMountBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addJCCGrass(on root: SCNNode) {
        if root.childNode(withName: "htJCCGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJCCGrass"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<5 {
            let g = GeometryKit3D.softChampionMountBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addJCCButterfly(on root: SCNNode) {
        if root.childNode(withName: "htJCCButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJCCButterfly"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<2 {
            let b = GeometryKit3D.softChampionMountBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJCCStone(on root: SCNNode) {
        if root.childNode(withName: "htJCCStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJCCStone"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<3 {
            let st = GeometryKit3D.softChampionMountBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addJCCSoil(on root: SCNNode) {
        if root.childNode(withName: "htJCCSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJCCSoil"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softChampionMountBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJCCCloth(on root: SCNNode) {
        if root.childNode(withName: "htJCCCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJCCCloth"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softChampionMountBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJCCBase(on root: SCNNode) {
        if root.childNode(withName: "htJCCBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJCCBase"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softChampionMountBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJCCShadow(on root: SCNNode) {
        if root.childNode(withName: "htJCCShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJCCShadow"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softChampionMountBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftChampionMountBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}

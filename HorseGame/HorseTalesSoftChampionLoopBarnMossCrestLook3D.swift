import SceneKit
import UIKit

/// Soft HT SoftChampionLoopBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftChampionLoopBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addJCFBlooms(on: root)
        addJCFStems(on: root)
        addJCFLeaves(on: root)
        addJCFBees(on: root)
        addJCFDew(on: root)
        addJCFGrass(on: root)
        addJCFButterfly(on: root)
        addJCFStone(on: root)
        addJCFSoil(on: root)
        addJCFCloth(on: root)
        addJCFBase(on: root)
        addJCFShadow(on: root)
        polishSoftChampionLoopBarnMossCrestMaterials(on: root)
    }

    private static func addJCFBlooms(on root: SCNNode) {
        if root.childNode(withName: "htJCFBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJCFBlooms"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<8 {
            let b = GeometryKit3D.softChampionLoopBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJCFStems(on root: SCNNode) {
        if root.childNode(withName: "htJCFStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJCFStems"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<8 {
            let st = GeometryKit3D.softChampionLoopBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addJCFLeaves(on root: SCNNode) {
        if root.childNode(withName: "htJCFLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJCFLeaves"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<5 {
            let l = GeometryKit3D.softChampionLoopBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addJCFBees(on root: SCNNode) {
        if root.childNode(withName: "htJCFBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJCFBees"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<3 {
            let b = GeometryKit3D.softChampionLoopBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJCFDew(on root: SCNNode) {
        if root.childNode(withName: "htJCFDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJCFDew"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<4 {
            let d = GeometryKit3D.softChampionLoopBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addJCFGrass(on root: SCNNode) {
        if root.childNode(withName: "htJCFGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJCFGrass"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<5 {
            let g = GeometryKit3D.softChampionLoopBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addJCFButterfly(on root: SCNNode) {
        if root.childNode(withName: "htJCFButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJCFButterfly"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<2 {
            let b = GeometryKit3D.softChampionLoopBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJCFStone(on root: SCNNode) {
        if root.childNode(withName: "htJCFStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJCFStone"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<3 {
            let st = GeometryKit3D.softChampionLoopBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addJCFSoil(on root: SCNNode) {
        if root.childNode(withName: "htJCFSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJCFSoil"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softChampionLoopBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJCFCloth(on root: SCNNode) {
        if root.childNode(withName: "htJCFCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJCFCloth"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softChampionLoopBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJCFBase(on root: SCNNode) {
        if root.childNode(withName: "htJCFBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJCFBase"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softChampionLoopBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJCFShadow(on root: SCNNode) {
        if root.childNode(withName: "htJCFShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJCFShadow"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softChampionLoopBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftChampionLoopBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}

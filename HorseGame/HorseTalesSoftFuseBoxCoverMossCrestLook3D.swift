import SceneKit
import UIKit

/// Soft HT SoftFuseBoxCoverMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftFuseBoxCoverMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addEALBlooms(on: root)
        addEALStems(on: root)
        addEALLeaves(on: root)
        addEALBees(on: root)
        addEALDew(on: root)
        addEALGrass(on: root)
        addEALButterfly(on: root)
        addEALStone(on: root)
        addEALSoil(on: root)
        addEALCloth(on: root)
        addEALBase(on: root)
        addEALShadow(on: root)
        polishSoftFuseBoxCoverMossCrestMaterials(on: root)
    }

    private static func addEALBlooms(on root: SCNNode) {
        if root.childNode(withName: "htEALBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEALBlooms"
        let p = WorldCoords3D.place(.house)
        for i in 0..<8 {
            let b = GeometryKit3D.softFuseBoxCoverMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addEALStems(on root: SCNNode) {
        if root.childNode(withName: "htEALStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEALStems"
        let p = WorldCoords3D.place(.house)
        for i in 0..<8 {
            let st = GeometryKit3D.softFuseBoxCoverMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addEALLeaves(on root: SCNNode) {
        if root.childNode(withName: "htEALLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEALLeaves"
        let p = WorldCoords3D.place(.house)
        for i in 0..<5 {
            let l = GeometryKit3D.softFuseBoxCoverMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addEALBees(on root: SCNNode) {
        if root.childNode(withName: "htEALBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEALBees"
        let p = WorldCoords3D.place(.house)
        for i in 0..<3 {
            let b = GeometryKit3D.softFuseBoxCoverMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addEALDew(on root: SCNNode) {
        if root.childNode(withName: "htEALDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEALDew"
        let p = WorldCoords3D.place(.house)
        for i in 0..<4 {
            let d = GeometryKit3D.softFuseBoxCoverMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addEALGrass(on root: SCNNode) {
        if root.childNode(withName: "htEALGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEALGrass"
        let p = WorldCoords3D.place(.house)
        for i in 0..<5 {
            let g = GeometryKit3D.softFuseBoxCoverMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addEALButterfly(on root: SCNNode) {
        if root.childNode(withName: "htEALButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEALButterfly"
        let p = WorldCoords3D.place(.house)
        for i in 0..<2 {
            let b = GeometryKit3D.softFuseBoxCoverMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addEALStone(on root: SCNNode) {
        if root.childNode(withName: "htEALStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEALStone"
        let p = WorldCoords3D.place(.house)
        for i in 0..<3 {
            let st = GeometryKit3D.softFuseBoxCoverMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addEALSoil(on root: SCNNode) {
        if root.childNode(withName: "htEALSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEALSoil"
        let p = WorldCoords3D.place(.house)
        let n = GeometryKit3D.softFuseBoxCoverMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addEALCloth(on root: SCNNode) {
        if root.childNode(withName: "htEALCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEALCloth"
        let p = WorldCoords3D.place(.house)
        let n = GeometryKit3D.softFuseBoxCoverMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addEALBase(on root: SCNNode) {
        if root.childNode(withName: "htEALBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEALBase"
        let p = WorldCoords3D.place(.house)
        let n = GeometryKit3D.softFuseBoxCoverMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addEALShadow(on root: SCNNode) {
        if root.childNode(withName: "htEALShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEALShadow"
        let p = WorldCoords3D.place(.house)
        let n = GeometryKit3D.softFuseBoxCoverMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftFuseBoxCoverMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}

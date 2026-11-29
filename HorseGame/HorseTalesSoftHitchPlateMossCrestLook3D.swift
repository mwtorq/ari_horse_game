import SceneKit
import UIKit

/// Soft HT SoftHitchPlateMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftHitchPlateMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addCBSBlooms(on: root)
        addCBSStems(on: root)
        addCBSLeaves(on: root)
        addCBSBees(on: root)
        addCBSDew(on: root)
        addCBSGrass(on: root)
        addCBSButterfly(on: root)
        addCBSStone(on: root)
        addCBSSoil(on: root)
        addCBSCloth(on: root)
        addCBSBase(on: root)
        addCBSShadow(on: root)
        polishSoftHitchPlateMossCrestMaterials(on: root)
    }

    private static func addCBSBlooms(on root: SCNNode) {
        if root.childNode(withName: "htCBSBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCBSBlooms"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let b = GeometryKit3D.softHitchPlateMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCBSStems(on root: SCNNode) {
        if root.childNode(withName: "htCBSStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCBSStems"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let st = GeometryKit3D.softHitchPlateMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addCBSLeaves(on root: SCNNode) {
        if root.childNode(withName: "htCBSLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCBSLeaves"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let l = GeometryKit3D.softHitchPlateMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addCBSBees(on root: SCNNode) {
        if root.childNode(withName: "htCBSBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCBSBees"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let b = GeometryKit3D.softHitchPlateMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCBSDew(on root: SCNNode) {
        if root.childNode(withName: "htCBSDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCBSDew"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<4 {
            let d = GeometryKit3D.softHitchPlateMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addCBSGrass(on root: SCNNode) {
        if root.childNode(withName: "htCBSGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCBSGrass"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let g = GeometryKit3D.softHitchPlateMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addCBSButterfly(on root: SCNNode) {
        if root.childNode(withName: "htCBSButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCBSButterfly"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<2 {
            let b = GeometryKit3D.softHitchPlateMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCBSStone(on root: SCNNode) {
        if root.childNode(withName: "htCBSStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCBSStone"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let st = GeometryKit3D.softHitchPlateMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addCBSSoil(on root: SCNNode) {
        if root.childNode(withName: "htCBSSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCBSSoil"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softHitchPlateMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCBSCloth(on root: SCNNode) {
        if root.childNode(withName: "htCBSCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCBSCloth"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softHitchPlateMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCBSBase(on root: SCNNode) {
        if root.childNode(withName: "htCBSBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCBSBase"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softHitchPlateMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCBSShadow(on root: SCNNode) {
        if root.childNode(withName: "htCBSShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCBSShadow"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softHitchPlateMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftHitchPlateMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}

import SceneKit
import UIKit

/// Soft HT SoftRollMountBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftRollMountBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addJTIBlooms(on: root)
        addJTIStems(on: root)
        addJTILeaves(on: root)
        addJTIBees(on: root)
        addJTIDew(on: root)
        addJTIGrass(on: root)
        addJTIButterfly(on: root)
        addJTIStone(on: root)
        addJTISoil(on: root)
        addJTICloth(on: root)
        addJTIBase(on: root)
        addJTIShadow(on: root)
        polishSoftRollMountBarnMossCrestMaterials(on: root)
    }

    private static func addJTIBlooms(on root: SCNNode) {
        if root.childNode(withName: "htJTIBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJTIBlooms"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<8 {
            let b = GeometryKit3D.softRollMountBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJTIStems(on root: SCNNode) {
        if root.childNode(withName: "htJTIStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJTIStems"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<8 {
            let st = GeometryKit3D.softRollMountBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addJTILeaves(on root: SCNNode) {
        if root.childNode(withName: "htJTILeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJTILeaves"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<5 {
            let l = GeometryKit3D.softRollMountBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addJTIBees(on root: SCNNode) {
        if root.childNode(withName: "htJTIBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJTIBees"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<3 {
            let b = GeometryKit3D.softRollMountBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJTIDew(on root: SCNNode) {
        if root.childNode(withName: "htJTIDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJTIDew"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<4 {
            let d = GeometryKit3D.softRollMountBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addJTIGrass(on root: SCNNode) {
        if root.childNode(withName: "htJTIGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJTIGrass"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<5 {
            let g = GeometryKit3D.softRollMountBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addJTIButterfly(on root: SCNNode) {
        if root.childNode(withName: "htJTIButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJTIButterfly"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<2 {
            let b = GeometryKit3D.softRollMountBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJTIStone(on root: SCNNode) {
        if root.childNode(withName: "htJTIStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJTIStone"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<3 {
            let st = GeometryKit3D.softRollMountBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addJTISoil(on root: SCNNode) {
        if root.childNode(withName: "htJTISoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJTISoil"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softRollMountBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJTICloth(on root: SCNNode) {
        if root.childNode(withName: "htJTICloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJTICloth"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softRollMountBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJTIBase(on root: SCNNode) {
        if root.childNode(withName: "htJTIBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJTIBase"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softRollMountBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJTIShadow(on root: SCNNode) {
        if root.childNode(withName: "htJTIShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJTIShadow"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softRollMountBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftRollMountBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}

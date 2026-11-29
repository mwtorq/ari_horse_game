import SceneKit
import UIKit

/// Soft HT SoftEyelashLichenCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftEyelashLichenCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addEyeBlooms(on: root)
        addEyeStems(on: root)
        addEyeLeaves(on: root)
        addEyeBees(on: root)
        addEyeDew(on: root)
        addEyeGrass(on: root)
        addEyeButterfly(on: root)
        addEyeStone(on: root)
        addEyeSoil(on: root)
        addEyeCloth(on: root)
        addEyeBase(on: root)
        addEyeShadow(on: root)
        polishSoftEyelashLichenCrestMaterials(on: root)
    }

    private static func addEyeBlooms(on root: SCNNode) {
        if root.childNode(withName: "htEyeBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEyeBlooms"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let b = GeometryKit3D.softEyelashLichenCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addEyeStems(on root: SCNNode) {
        if root.childNode(withName: "htEyeStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEyeStems"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let st = GeometryKit3D.softEyelashLichenCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addEyeLeaves(on root: SCNNode) {
        if root.childNode(withName: "htEyeLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEyeLeaves"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let l = GeometryKit3D.softEyelashLichenCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addEyeBees(on root: SCNNode) {
        if root.childNode(withName: "htEyeBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEyeBees"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let b = GeometryKit3D.softEyelashLichenCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addEyeDew(on root: SCNNode) {
        if root.childNode(withName: "htEyeDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEyeDew"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<4 {
            let d = GeometryKit3D.softEyelashLichenCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addEyeGrass(on root: SCNNode) {
        if root.childNode(withName: "htEyeGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEyeGrass"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let g = GeometryKit3D.softEyelashLichenCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addEyeButterfly(on root: SCNNode) {
        if root.childNode(withName: "htEyeButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEyeButterfly"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<2 {
            let b = GeometryKit3D.softEyelashLichenCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addEyeStone(on root: SCNNode) {
        if root.childNode(withName: "htEyeStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEyeStone"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let st = GeometryKit3D.softEyelashLichenCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addEyeSoil(on root: SCNNode) {
        if root.childNode(withName: "htEyeSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEyeSoil"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softEyelashLichenCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addEyeCloth(on root: SCNNode) {
        if root.childNode(withName: "htEyeCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEyeCloth"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softEyelashLichenCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addEyeBase(on root: SCNNode) {
        if root.childNode(withName: "htEyeBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEyeBase"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softEyelashLichenCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addEyeShadow(on root: SCNNode) {
        if root.childNode(withName: "htEyeShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEyeShadow"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softEyelashLichenCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftEyelashLichenCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}

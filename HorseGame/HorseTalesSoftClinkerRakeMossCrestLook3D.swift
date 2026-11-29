import SceneKit
import UIKit

/// Soft HT SoftClinkerRakeMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftClinkerRakeMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addCDIBlooms(on: root)
        addCDIStems(on: root)
        addCDILeaves(on: root)
        addCDIBees(on: root)
        addCDIDew(on: root)
        addCDIGrass(on: root)
        addCDIButterfly(on: root)
        addCDIStone(on: root)
        addCDISoil(on: root)
        addCDICloth(on: root)
        addCDIBase(on: root)
        addCDIShadow(on: root)
        polishSoftClinkerRakeMossCrestMaterials(on: root)
    }

    private static func addCDIBlooms(on root: SCNNode) {
        if root.childNode(withName: "htCDIBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCDIBlooms"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let b = GeometryKit3D.softClinkerRakeMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCDIStems(on root: SCNNode) {
        if root.childNode(withName: "htCDIStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCDIStems"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let st = GeometryKit3D.softClinkerRakeMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addCDILeaves(on root: SCNNode) {
        if root.childNode(withName: "htCDILeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCDILeaves"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let l = GeometryKit3D.softClinkerRakeMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addCDIBees(on root: SCNNode) {
        if root.childNode(withName: "htCDIBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCDIBees"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let b = GeometryKit3D.softClinkerRakeMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCDIDew(on root: SCNNode) {
        if root.childNode(withName: "htCDIDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCDIDew"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<4 {
            let d = GeometryKit3D.softClinkerRakeMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addCDIGrass(on root: SCNNode) {
        if root.childNode(withName: "htCDIGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCDIGrass"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let g = GeometryKit3D.softClinkerRakeMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addCDIButterfly(on root: SCNNode) {
        if root.childNode(withName: "htCDIButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCDIButterfly"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<2 {
            let b = GeometryKit3D.softClinkerRakeMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCDIStone(on root: SCNNode) {
        if root.childNode(withName: "htCDIStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCDIStone"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let st = GeometryKit3D.softClinkerRakeMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addCDISoil(on root: SCNNode) {
        if root.childNode(withName: "htCDISoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCDISoil"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softClinkerRakeMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCDICloth(on root: SCNNode) {
        if root.childNode(withName: "htCDICloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCDICloth"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softClinkerRakeMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCDIBase(on root: SCNNode) {
        if root.childNode(withName: "htCDIBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCDIBase"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softClinkerRakeMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCDIShadow(on root: SCNNode) {
        if root.childNode(withName: "htCDIShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCDIShadow"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softClinkerRakeMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftClinkerRakeMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}

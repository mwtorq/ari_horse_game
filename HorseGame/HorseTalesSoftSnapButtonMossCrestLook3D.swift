import SceneKit
import UIKit

/// Soft HT SoftSnapButtonMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftSnapButtonMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addCPIBlooms(on: root)
        addCPIStems(on: root)
        addCPILeaves(on: root)
        addCPIBees(on: root)
        addCPIDew(on: root)
        addCPIGrass(on: root)
        addCPIButterfly(on: root)
        addCPIStone(on: root)
        addCPISoil(on: root)
        addCPICloth(on: root)
        addCPIBase(on: root)
        addCPIShadow(on: root)
        polishSoftSnapButtonMossCrestMaterials(on: root)
    }

    private static func addCPIBlooms(on root: SCNNode) {
        if root.childNode(withName: "htCPIBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCPIBlooms"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let b = GeometryKit3D.softSnapButtonMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCPIStems(on root: SCNNode) {
        if root.childNode(withName: "htCPIStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCPIStems"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let st = GeometryKit3D.softSnapButtonMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addCPILeaves(on root: SCNNode) {
        if root.childNode(withName: "htCPILeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCPILeaves"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let l = GeometryKit3D.softSnapButtonMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addCPIBees(on root: SCNNode) {
        if root.childNode(withName: "htCPIBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCPIBees"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let b = GeometryKit3D.softSnapButtonMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCPIDew(on root: SCNNode) {
        if root.childNode(withName: "htCPIDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCPIDew"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<4 {
            let d = GeometryKit3D.softSnapButtonMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addCPIGrass(on root: SCNNode) {
        if root.childNode(withName: "htCPIGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCPIGrass"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let g = GeometryKit3D.softSnapButtonMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addCPIButterfly(on root: SCNNode) {
        if root.childNode(withName: "htCPIButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCPIButterfly"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<2 {
            let b = GeometryKit3D.softSnapButtonMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCPIStone(on root: SCNNode) {
        if root.childNode(withName: "htCPIStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCPIStone"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let st = GeometryKit3D.softSnapButtonMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addCPISoil(on root: SCNNode) {
        if root.childNode(withName: "htCPISoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCPISoil"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softSnapButtonMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCPICloth(on root: SCNNode) {
        if root.childNode(withName: "htCPICloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCPICloth"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softSnapButtonMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCPIBase(on root: SCNNode) {
        if root.childNode(withName: "htCPIBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCPIBase"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softSnapButtonMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCPIShadow(on root: SCNNode) {
        if root.childNode(withName: "htCPIShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCPIShadow"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softSnapButtonMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftSnapButtonMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}

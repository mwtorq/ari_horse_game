import SceneKit
import UIKit

/// Soft HT SoftCartWheelMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftCartWheelMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addBWIBlooms(on: root)
        addBWIStems(on: root)
        addBWILeaves(on: root)
        addBWIBees(on: root)
        addBWIDew(on: root)
        addBWIGrass(on: root)
        addBWIButterfly(on: root)
        addBWIStone(on: root)
        addBWISoil(on: root)
        addBWICloth(on: root)
        addBWIBase(on: root)
        addBWIShadow(on: root)
        polishSoftCartWheelMossCrestMaterials(on: root)
    }

    private static func addBWIBlooms(on root: SCNNode) {
        if root.childNode(withName: "htBWIBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBWIBlooms"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<8 {
            let b = GeometryKit3D.softCartWheelMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBWIStems(on root: SCNNode) {
        if root.childNode(withName: "htBWIStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBWIStems"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<8 {
            let st = GeometryKit3D.softCartWheelMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addBWILeaves(on root: SCNNode) {
        if root.childNode(withName: "htBWILeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBWILeaves"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<5 {
            let l = GeometryKit3D.softCartWheelMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addBWIBees(on root: SCNNode) {
        if root.childNode(withName: "htBWIBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBWIBees"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<3 {
            let b = GeometryKit3D.softCartWheelMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBWIDew(on root: SCNNode) {
        if root.childNode(withName: "htBWIDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBWIDew"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<4 {
            let d = GeometryKit3D.softCartWheelMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addBWIGrass(on root: SCNNode) {
        if root.childNode(withName: "htBWIGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBWIGrass"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<5 {
            let g = GeometryKit3D.softCartWheelMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addBWIButterfly(on root: SCNNode) {
        if root.childNode(withName: "htBWIButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBWIButterfly"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<2 {
            let b = GeometryKit3D.softCartWheelMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBWIStone(on root: SCNNode) {
        if root.childNode(withName: "htBWIStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBWIStone"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<3 {
            let st = GeometryKit3D.softCartWheelMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addBWISoil(on root: SCNNode) {
        if root.childNode(withName: "htBWISoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBWISoil"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softCartWheelMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBWICloth(on root: SCNNode) {
        if root.childNode(withName: "htBWICloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBWICloth"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softCartWheelMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBWIBase(on root: SCNNode) {
        if root.childNode(withName: "htBWIBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBWIBase"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softCartWheelMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBWIShadow(on root: SCNNode) {
        if root.childNode(withName: "htBWIShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBWIShadow"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softCartWheelMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftCartWheelMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}

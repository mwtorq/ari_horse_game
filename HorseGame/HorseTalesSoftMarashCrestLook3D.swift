import SceneKit
import UIKit

/// Soft HT SoftMarashCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftMarashCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addMavBlooms(on: root)
        addMavStems(on: root)
        addMavLeaves(on: root)
        addMavBees(on: root)
        addMavDew(on: root)
        addMavGrass(on: root)
        addMavButterfly(on: root)
        addMavStone(on: root)
        addMavSoil(on: root)
        addMavCloth(on: root)
        addMavBase(on: root)
        addMavShadow(on: root)
        polishSoftMarashCrestMaterials(on: root)
    }

    private static func addMavBlooms(on root: SCNNode) {
        if root.childNode(withName: "htMavBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htMavBlooms"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let b = GeometryKit3D.softMarashCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addMavStems(on root: SCNNode) {
        if root.childNode(withName: "htMavStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htMavStems"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let st = GeometryKit3D.softMarashCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addMavLeaves(on root: SCNNode) {
        if root.childNode(withName: "htMavLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htMavLeaves"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let l = GeometryKit3D.softMarashCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addMavBees(on root: SCNNode) {
        if root.childNode(withName: "htMavBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htMavBees"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let b = GeometryKit3D.softMarashCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addMavDew(on root: SCNNode) {
        if root.childNode(withName: "htMavDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htMavDew"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<4 {
            let d = GeometryKit3D.softMarashCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addMavGrass(on root: SCNNode) {
        if root.childNode(withName: "htMavGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htMavGrass"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let g = GeometryKit3D.softMarashCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addMavButterfly(on root: SCNNode) {
        if root.childNode(withName: "htMavButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htMavButterfly"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<2 {
            let b = GeometryKit3D.softMarashCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addMavStone(on root: SCNNode) {
        if root.childNode(withName: "htMavStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htMavStone"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let st = GeometryKit3D.softMarashCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addMavSoil(on root: SCNNode) {
        if root.childNode(withName: "htMavSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htMavSoil"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softMarashCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addMavCloth(on root: SCNNode) {
        if root.childNode(withName: "htMavCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htMavCloth"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softMarashCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addMavBase(on root: SCNNode) {
        if root.childNode(withName: "htMavBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htMavBase"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softMarashCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addMavShadow(on root: SCNNode) {
        if root.childNode(withName: "htMavShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htMavShadow"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softMarashCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftMarashCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}

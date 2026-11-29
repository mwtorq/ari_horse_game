import SceneKit
import UIKit

/// Soft HT SoftBarkScriptCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftBarkScriptCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addBavBlooms(on: root)
        addBavStems(on: root)
        addBavLeaves(on: root)
        addBavBees(on: root)
        addBavDew(on: root)
        addBavGrass(on: root)
        addBavButterfly(on: root)
        addBavStone(on: root)
        addBavSoil(on: root)
        addBavCloth(on: root)
        addBavBase(on: root)
        addBavShadow(on: root)
        polishSoftBarkScriptCrestMaterials(on: root)
    }

    private static func addBavBlooms(on root: SCNNode) {
        if root.childNode(withName: "htBavBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBavBlooms"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<8 {
            let b = GeometryKit3D.softBarkScriptCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBavStems(on root: SCNNode) {
        if root.childNode(withName: "htBavStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBavStems"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<8 {
            let st = GeometryKit3D.softBarkScriptCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addBavLeaves(on root: SCNNode) {
        if root.childNode(withName: "htBavLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBavLeaves"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<5 {
            let l = GeometryKit3D.softBarkScriptCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addBavBees(on root: SCNNode) {
        if root.childNode(withName: "htBavBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBavBees"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<3 {
            let b = GeometryKit3D.softBarkScriptCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBavDew(on root: SCNNode) {
        if root.childNode(withName: "htBavDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBavDew"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<4 {
            let d = GeometryKit3D.softBarkScriptCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addBavGrass(on root: SCNNode) {
        if root.childNode(withName: "htBavGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBavGrass"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<5 {
            let g = GeometryKit3D.softBarkScriptCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addBavButterfly(on root: SCNNode) {
        if root.childNode(withName: "htBavButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBavButterfly"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<2 {
            let b = GeometryKit3D.softBarkScriptCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBavStone(on root: SCNNode) {
        if root.childNode(withName: "htBavStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBavStone"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<3 {
            let st = GeometryKit3D.softBarkScriptCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addBavSoil(on root: SCNNode) {
        if root.childNode(withName: "htBavSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBavSoil"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softBarkScriptCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBavCloth(on root: SCNNode) {
        if root.childNode(withName: "htBavCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBavCloth"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softBarkScriptCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBavBase(on root: SCNNode) {
        if root.childNode(withName: "htBavBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBavBase"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softBarkScriptCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBavShadow(on root: SCNNode) {
        if root.childNode(withName: "htBavShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBavShadow"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softBarkScriptCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftBarkScriptCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}

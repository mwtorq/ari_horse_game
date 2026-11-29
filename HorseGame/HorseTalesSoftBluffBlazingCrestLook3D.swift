import SceneKit
import UIKit

/// Soft HT SoftBluffBlazingCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftBluffBlazingCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addBlfBlooms(on: root)
        addBlfStems(on: root)
        addBlfLeaves(on: root)
        addBlfBees(on: root)
        addBlfDew(on: root)
        addBlfGrass(on: root)
        addBlfButterfly(on: root)
        addBlfStone(on: root)
        addBlfSoil(on: root)
        addBlfCloth(on: root)
        addBlfBase(on: root)
        addBlfShadow(on: root)
        polishSoftBluffBlazingCrestMaterials(on: root)
    }

    private static func addBlfBlooms(on root: SCNNode) {
        if root.childNode(withName: "htBlfBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBlfBlooms"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let b = GeometryKit3D.softBluffBlazingCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBlfStems(on root: SCNNode) {
        if root.childNode(withName: "htBlfStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBlfStems"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let st = GeometryKit3D.softBluffBlazingCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addBlfLeaves(on root: SCNNode) {
        if root.childNode(withName: "htBlfLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBlfLeaves"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let l = GeometryKit3D.softBluffBlazingCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addBlfBees(on root: SCNNode) {
        if root.childNode(withName: "htBlfBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBlfBees"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let b = GeometryKit3D.softBluffBlazingCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBlfDew(on root: SCNNode) {
        if root.childNode(withName: "htBlfDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBlfDew"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<4 {
            let d = GeometryKit3D.softBluffBlazingCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addBlfGrass(on root: SCNNode) {
        if root.childNode(withName: "htBlfGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBlfGrass"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let g = GeometryKit3D.softBluffBlazingCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addBlfButterfly(on root: SCNNode) {
        if root.childNode(withName: "htBlfButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBlfButterfly"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<2 {
            let b = GeometryKit3D.softBluffBlazingCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBlfStone(on root: SCNNode) {
        if root.childNode(withName: "htBlfStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBlfStone"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let st = GeometryKit3D.softBluffBlazingCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addBlfSoil(on root: SCNNode) {
        if root.childNode(withName: "htBlfSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBlfSoil"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softBluffBlazingCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBlfCloth(on root: SCNNode) {
        if root.childNode(withName: "htBlfCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBlfCloth"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softBluffBlazingCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBlfBase(on root: SCNNode) {
        if root.childNode(withName: "htBlfBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBlfBase"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softBluffBlazingCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBlfShadow(on root: SCNNode) {
        if root.childNode(withName: "htBlfShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBlfShadow"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softBluffBlazingCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftBluffBlazingCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}

import SceneKit
import UIKit

/// Soft HT SoftKimberwickBitMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftKimberwickBitMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addFICBlooms(on: root)
        addFICStems(on: root)
        addFICLeaves(on: root)
        addFICBees(on: root)
        addFICDew(on: root)
        addFICGrass(on: root)
        addFICButterfly(on: root)
        addFICStone(on: root)
        addFICSoil(on: root)
        addFICCloth(on: root)
        addFICBase(on: root)
        addFICShadow(on: root)
        polishSoftKimberwickBitMossCrestMaterials(on: root)
    }

    private static func addFICBlooms(on root: SCNNode) {
        if root.childNode(withName: "htFICBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFICBlooms"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<8 {
            let b = GeometryKit3D.softKimberwickBitMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFICStems(on root: SCNNode) {
        if root.childNode(withName: "htFICStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFICStems"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<8 {
            let st = GeometryKit3D.softKimberwickBitMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addFICLeaves(on root: SCNNode) {
        if root.childNode(withName: "htFICLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFICLeaves"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<5 {
            let l = GeometryKit3D.softKimberwickBitMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addFICBees(on root: SCNNode) {
        if root.childNode(withName: "htFICBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFICBees"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<3 {
            let b = GeometryKit3D.softKimberwickBitMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFICDew(on root: SCNNode) {
        if root.childNode(withName: "htFICDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFICDew"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<4 {
            let d = GeometryKit3D.softKimberwickBitMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addFICGrass(on root: SCNNode) {
        if root.childNode(withName: "htFICGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFICGrass"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<5 {
            let g = GeometryKit3D.softKimberwickBitMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addFICButterfly(on root: SCNNode) {
        if root.childNode(withName: "htFICButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFICButterfly"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<2 {
            let b = GeometryKit3D.softKimberwickBitMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFICStone(on root: SCNNode) {
        if root.childNode(withName: "htFICStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFICStone"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<3 {
            let st = GeometryKit3D.softKimberwickBitMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addFICSoil(on root: SCNNode) {
        if root.childNode(withName: "htFICSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFICSoil"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softKimberwickBitMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFICCloth(on root: SCNNode) {
        if root.childNode(withName: "htFICCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFICCloth"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softKimberwickBitMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFICBase(on root: SCNNode) {
        if root.childNode(withName: "htFICBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFICBase"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softKimberwickBitMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFICShadow(on root: SCNNode) {
        if root.childNode(withName: "htFICShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFICShadow"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softKimberwickBitMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftKimberwickBitMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}

import SceneKit
import UIKit

/// Soft HT SoftKimberwickRaceMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftKimberwickRaceMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addGLOBlooms(on: root)
        addGLOStems(on: root)
        addGLOLeaves(on: root)
        addGLOBees(on: root)
        addGLODew(on: root)
        addGLOGrass(on: root)
        addGLOButterfly(on: root)
        addGLOStone(on: root)
        addGLOSoil(on: root)
        addGLOCloth(on: root)
        addGLOBase(on: root)
        addGLOShadow(on: root)
        polishSoftKimberwickRaceMossCrestMaterials(on: root)
    }

    private static func addGLOBlooms(on root: SCNNode) {
        if root.childNode(withName: "htGLOBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGLOBlooms"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let b = GeometryKit3D.softKimberwickRaceMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGLOStems(on root: SCNNode) {
        if root.childNode(withName: "htGLOStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGLOStems"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let st = GeometryKit3D.softKimberwickRaceMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addGLOLeaves(on root: SCNNode) {
        if root.childNode(withName: "htGLOLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGLOLeaves"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let l = GeometryKit3D.softKimberwickRaceMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addGLOBees(on root: SCNNode) {
        if root.childNode(withName: "htGLOBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGLOBees"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let b = GeometryKit3D.softKimberwickRaceMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGLODew(on root: SCNNode) {
        if root.childNode(withName: "htGLODew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGLODew"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<4 {
            let d = GeometryKit3D.softKimberwickRaceMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addGLOGrass(on root: SCNNode) {
        if root.childNode(withName: "htGLOGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGLOGrass"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let g = GeometryKit3D.softKimberwickRaceMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addGLOButterfly(on root: SCNNode) {
        if root.childNode(withName: "htGLOButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGLOButterfly"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<2 {
            let b = GeometryKit3D.softKimberwickRaceMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGLOStone(on root: SCNNode) {
        if root.childNode(withName: "htGLOStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGLOStone"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let st = GeometryKit3D.softKimberwickRaceMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addGLOSoil(on root: SCNNode) {
        if root.childNode(withName: "htGLOSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGLOSoil"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softKimberwickRaceMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGLOCloth(on root: SCNNode) {
        if root.childNode(withName: "htGLOCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGLOCloth"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softKimberwickRaceMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGLOBase(on root: SCNNode) {
        if root.childNode(withName: "htGLOBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGLOBase"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softKimberwickRaceMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGLOShadow(on root: SCNNode) {
        if root.childNode(withName: "htGLOShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGLOShadow"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softKimberwickRaceMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftKimberwickRaceMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}

import SceneKit
import UIKit

/// Soft HT SoftHackamoreRaceMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftHackamoreRaceMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addGLSBlooms(on: root)
        addGLSStems(on: root)
        addGLSLeaves(on: root)
        addGLSBees(on: root)
        addGLSDew(on: root)
        addGLSGrass(on: root)
        addGLSButterfly(on: root)
        addGLSStone(on: root)
        addGLSSoil(on: root)
        addGLSCloth(on: root)
        addGLSBase(on: root)
        addGLSShadow(on: root)
        polishSoftHackamoreRaceMossCrestMaterials(on: root)
    }

    private static func addGLSBlooms(on root: SCNNode) {
        if root.childNode(withName: "htGLSBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGLSBlooms"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let b = GeometryKit3D.softHackamoreRaceMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGLSStems(on root: SCNNode) {
        if root.childNode(withName: "htGLSStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGLSStems"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let st = GeometryKit3D.softHackamoreRaceMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addGLSLeaves(on root: SCNNode) {
        if root.childNode(withName: "htGLSLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGLSLeaves"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let l = GeometryKit3D.softHackamoreRaceMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addGLSBees(on root: SCNNode) {
        if root.childNode(withName: "htGLSBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGLSBees"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let b = GeometryKit3D.softHackamoreRaceMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGLSDew(on root: SCNNode) {
        if root.childNode(withName: "htGLSDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGLSDew"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<4 {
            let d = GeometryKit3D.softHackamoreRaceMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addGLSGrass(on root: SCNNode) {
        if root.childNode(withName: "htGLSGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGLSGrass"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let g = GeometryKit3D.softHackamoreRaceMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addGLSButterfly(on root: SCNNode) {
        if root.childNode(withName: "htGLSButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGLSButterfly"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<2 {
            let b = GeometryKit3D.softHackamoreRaceMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGLSStone(on root: SCNNode) {
        if root.childNode(withName: "htGLSStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGLSStone"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let st = GeometryKit3D.softHackamoreRaceMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addGLSSoil(on root: SCNNode) {
        if root.childNode(withName: "htGLSSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGLSSoil"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softHackamoreRaceMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGLSCloth(on root: SCNNode) {
        if root.childNode(withName: "htGLSCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGLSCloth"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softHackamoreRaceMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGLSBase(on root: SCNNode) {
        if root.childNode(withName: "htGLSBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGLSBase"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softHackamoreRaceMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGLSShadow(on root: SCNNode) {
        if root.childNode(withName: "htGLSShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGLSShadow"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softHackamoreRaceMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftHackamoreRaceMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}

import SceneKit
import UIKit

/// Soft HT SoftEmblemFrameBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftEmblemFrameBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addJUOBlooms(on: root)
        addJUOStems(on: root)
        addJUOLeaves(on: root)
        addJUOBees(on: root)
        addJUODew(on: root)
        addJUOGrass(on: root)
        addJUOButterfly(on: root)
        addJUOStone(on: root)
        addJUOSoil(on: root)
        addJUOCloth(on: root)
        addJUOBase(on: root)
        addJUOShadow(on: root)
        polishSoftEmblemFrameBarnMossCrestMaterials(on: root)
    }

    private static func addJUOBlooms(on root: SCNNode) {
        if root.childNode(withName: "htJUOBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJUOBlooms"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<8 {
            let b = GeometryKit3D.softEmblemFrameBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJUOStems(on root: SCNNode) {
        if root.childNode(withName: "htJUOStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJUOStems"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<8 {
            let st = GeometryKit3D.softEmblemFrameBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addJUOLeaves(on root: SCNNode) {
        if root.childNode(withName: "htJUOLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJUOLeaves"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<5 {
            let l = GeometryKit3D.softEmblemFrameBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addJUOBees(on root: SCNNode) {
        if root.childNode(withName: "htJUOBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJUOBees"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<3 {
            let b = GeometryKit3D.softEmblemFrameBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJUODew(on root: SCNNode) {
        if root.childNode(withName: "htJUODew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJUODew"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<4 {
            let d = GeometryKit3D.softEmblemFrameBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addJUOGrass(on root: SCNNode) {
        if root.childNode(withName: "htJUOGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJUOGrass"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<5 {
            let g = GeometryKit3D.softEmblemFrameBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addJUOButterfly(on root: SCNNode) {
        if root.childNode(withName: "htJUOButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJUOButterfly"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<2 {
            let b = GeometryKit3D.softEmblemFrameBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJUOStone(on root: SCNNode) {
        if root.childNode(withName: "htJUOStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJUOStone"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<3 {
            let st = GeometryKit3D.softEmblemFrameBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addJUOSoil(on root: SCNNode) {
        if root.childNode(withName: "htJUOSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJUOSoil"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softEmblemFrameBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJUOCloth(on root: SCNNode) {
        if root.childNode(withName: "htJUOCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJUOCloth"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softEmblemFrameBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJUOBase(on root: SCNNode) {
        if root.childNode(withName: "htJUOBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJUOBase"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softEmblemFrameBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJUOShadow(on root: SCNNode) {
        if root.childNode(withName: "htJUOShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJUOShadow"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softEmblemFrameBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftEmblemFrameBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}

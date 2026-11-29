import SceneKit
import UIKit

/// Soft HT SoftLabSinkMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftLabSinkMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addCLSBlooms(on: root)
        addCLSStems(on: root)
        addCLSLeaves(on: root)
        addCLSBees(on: root)
        addCLSDew(on: root)
        addCLSGrass(on: root)
        addCLSButterfly(on: root)
        addCLSStone(on: root)
        addCLSSoil(on: root)
        addCLSCloth(on: root)
        addCLSBase(on: root)
        addCLSShadow(on: root)
        polishSoftLabSinkMossCrestMaterials(on: root)
    }

    private static func addCLSBlooms(on root: SCNNode) {
        if root.childNode(withName: "htCLSBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCLSBlooms"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<8 {
            let b = GeometryKit3D.softLabSinkMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCLSStems(on root: SCNNode) {
        if root.childNode(withName: "htCLSStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCLSStems"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<8 {
            let st = GeometryKit3D.softLabSinkMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addCLSLeaves(on root: SCNNode) {
        if root.childNode(withName: "htCLSLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCLSLeaves"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<5 {
            let l = GeometryKit3D.softLabSinkMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addCLSBees(on root: SCNNode) {
        if root.childNode(withName: "htCLSBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCLSBees"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<3 {
            let b = GeometryKit3D.softLabSinkMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCLSDew(on root: SCNNode) {
        if root.childNode(withName: "htCLSDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCLSDew"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<4 {
            let d = GeometryKit3D.softLabSinkMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addCLSGrass(on root: SCNNode) {
        if root.childNode(withName: "htCLSGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCLSGrass"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<5 {
            let g = GeometryKit3D.softLabSinkMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addCLSButterfly(on root: SCNNode) {
        if root.childNode(withName: "htCLSButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCLSButterfly"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<2 {
            let b = GeometryKit3D.softLabSinkMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCLSStone(on root: SCNNode) {
        if root.childNode(withName: "htCLSStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCLSStone"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<3 {
            let st = GeometryKit3D.softLabSinkMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addCLSSoil(on root: SCNNode) {
        if root.childNode(withName: "htCLSSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCLSSoil"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softLabSinkMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCLSCloth(on root: SCNNode) {
        if root.childNode(withName: "htCLSCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCLSCloth"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softLabSinkMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCLSBase(on root: SCNNode) {
        if root.childNode(withName: "htCLSBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCLSBase"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softLabSinkMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCLSShadow(on root: SCNNode) {
        if root.childNode(withName: "htCLSShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCLSShadow"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softLabSinkMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftLabSinkMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}

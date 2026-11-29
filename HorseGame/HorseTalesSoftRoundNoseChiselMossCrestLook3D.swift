import SceneKit
import UIKit

/// Soft HT SoftRoundNoseChiselMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftRoundNoseChiselMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addDBSBlooms(on: root)
        addDBSStems(on: root)
        addDBSLeaves(on: root)
        addDBSBees(on: root)
        addDBSDew(on: root)
        addDBSGrass(on: root)
        addDBSButterfly(on: root)
        addDBSStone(on: root)
        addDBSSoil(on: root)
        addDBSCloth(on: root)
        addDBSBase(on: root)
        addDBSShadow(on: root)
        polishSoftRoundNoseChiselMossCrestMaterials(on: root)
    }

    private static func addDBSBlooms(on root: SCNNode) {
        if root.childNode(withName: "htDBSBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDBSBlooms"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<8 {
            let b = GeometryKit3D.softRoundNoseChiselMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDBSStems(on root: SCNNode) {
        if root.childNode(withName: "htDBSStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDBSStems"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<8 {
            let st = GeometryKit3D.softRoundNoseChiselMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addDBSLeaves(on root: SCNNode) {
        if root.childNode(withName: "htDBSLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDBSLeaves"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<5 {
            let l = GeometryKit3D.softRoundNoseChiselMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addDBSBees(on root: SCNNode) {
        if root.childNode(withName: "htDBSBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDBSBees"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<3 {
            let b = GeometryKit3D.softRoundNoseChiselMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDBSDew(on root: SCNNode) {
        if root.childNode(withName: "htDBSDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDBSDew"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<4 {
            let d = GeometryKit3D.softRoundNoseChiselMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addDBSGrass(on root: SCNNode) {
        if root.childNode(withName: "htDBSGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDBSGrass"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<5 {
            let g = GeometryKit3D.softRoundNoseChiselMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addDBSButterfly(on root: SCNNode) {
        if root.childNode(withName: "htDBSButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDBSButterfly"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<2 {
            let b = GeometryKit3D.softRoundNoseChiselMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDBSStone(on root: SCNNode) {
        if root.childNode(withName: "htDBSStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDBSStone"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<3 {
            let st = GeometryKit3D.softRoundNoseChiselMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addDBSSoil(on root: SCNNode) {
        if root.childNode(withName: "htDBSSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDBSSoil"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softRoundNoseChiselMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDBSCloth(on root: SCNNode) {
        if root.childNode(withName: "htDBSCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDBSCloth"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softRoundNoseChiselMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDBSBase(on root: SCNNode) {
        if root.childNode(withName: "htDBSBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDBSBase"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softRoundNoseChiselMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDBSShadow(on root: SCNNode) {
        if root.childNode(withName: "htDBSShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDBSShadow"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softRoundNoseChiselMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftRoundNoseChiselMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}

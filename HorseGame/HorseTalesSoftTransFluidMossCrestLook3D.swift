import SceneKit
import UIKit

/// Soft HT SoftTransFluidMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftTransFluidMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addEDSBlooms(on: root)
        addEDSStems(on: root)
        addEDSLeaves(on: root)
        addEDSBees(on: root)
        addEDSDew(on: root)
        addEDSGrass(on: root)
        addEDSButterfly(on: root)
        addEDSStone(on: root)
        addEDSSoil(on: root)
        addEDSCloth(on: root)
        addEDSBase(on: root)
        addEDSShadow(on: root)
        polishSoftTransFluidMossCrestMaterials(on: root)
    }

    private static func addEDSBlooms(on root: SCNNode) {
        if root.childNode(withName: "htEDSBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEDSBlooms"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<8 {
            let b = GeometryKit3D.softTransFluidMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addEDSStems(on root: SCNNode) {
        if root.childNode(withName: "htEDSStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEDSStems"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<8 {
            let st = GeometryKit3D.softTransFluidMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addEDSLeaves(on root: SCNNode) {
        if root.childNode(withName: "htEDSLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEDSLeaves"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<5 {
            let l = GeometryKit3D.softTransFluidMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addEDSBees(on root: SCNNode) {
        if root.childNode(withName: "htEDSBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEDSBees"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<3 {
            let b = GeometryKit3D.softTransFluidMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addEDSDew(on root: SCNNode) {
        if root.childNode(withName: "htEDSDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEDSDew"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<4 {
            let d = GeometryKit3D.softTransFluidMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addEDSGrass(on root: SCNNode) {
        if root.childNode(withName: "htEDSGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEDSGrass"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<5 {
            let g = GeometryKit3D.softTransFluidMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addEDSButterfly(on root: SCNNode) {
        if root.childNode(withName: "htEDSButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEDSButterfly"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<2 {
            let b = GeometryKit3D.softTransFluidMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addEDSStone(on root: SCNNode) {
        if root.childNode(withName: "htEDSStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEDSStone"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<3 {
            let st = GeometryKit3D.softTransFluidMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addEDSSoil(on root: SCNNode) {
        if root.childNode(withName: "htEDSSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEDSSoil"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softTransFluidMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addEDSCloth(on root: SCNNode) {
        if root.childNode(withName: "htEDSCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEDSCloth"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softTransFluidMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addEDSBase(on root: SCNNode) {
        if root.childNode(withName: "htEDSBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEDSBase"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softTransFluidMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addEDSShadow(on root: SCNNode) {
        if root.childNode(withName: "htEDSShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEDSShadow"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softTransFluidMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftTransFluidMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}

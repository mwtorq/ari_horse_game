import SceneKit
import UIKit

/// Soft HT SoftXRayMarkerBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftXRayMarkerBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addGGSBlooms(on: root)
        addGGSStems(on: root)
        addGGSLeaves(on: root)
        addGGSBees(on: root)
        addGGSDew(on: root)
        addGGSGrass(on: root)
        addGGSButterfly(on: root)
        addGGSStone(on: root)
        addGGSSoil(on: root)
        addGGSCloth(on: root)
        addGGSBase(on: root)
        addGGSShadow(on: root)
        polishSoftXRayMarkerBarnMossCrestMaterials(on: root)
    }

    private static func addGGSBlooms(on root: SCNNode) {
        if root.childNode(withName: "htGGSBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGGSBlooms"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<8 {
            let b = GeometryKit3D.softXRayMarkerBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGGSStems(on root: SCNNode) {
        if root.childNode(withName: "htGGSStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGGSStems"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<8 {
            let st = GeometryKit3D.softXRayMarkerBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addGGSLeaves(on root: SCNNode) {
        if root.childNode(withName: "htGGSLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGGSLeaves"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<5 {
            let l = GeometryKit3D.softXRayMarkerBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addGGSBees(on root: SCNNode) {
        if root.childNode(withName: "htGGSBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGGSBees"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<3 {
            let b = GeometryKit3D.softXRayMarkerBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGGSDew(on root: SCNNode) {
        if root.childNode(withName: "htGGSDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGGSDew"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<4 {
            let d = GeometryKit3D.softXRayMarkerBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addGGSGrass(on root: SCNNode) {
        if root.childNode(withName: "htGGSGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGGSGrass"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<5 {
            let g = GeometryKit3D.softXRayMarkerBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addGGSButterfly(on root: SCNNode) {
        if root.childNode(withName: "htGGSButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGGSButterfly"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<2 {
            let b = GeometryKit3D.softXRayMarkerBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGGSStone(on root: SCNNode) {
        if root.childNode(withName: "htGGSStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGGSStone"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<3 {
            let st = GeometryKit3D.softXRayMarkerBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addGGSSoil(on root: SCNNode) {
        if root.childNode(withName: "htGGSSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGGSSoil"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softXRayMarkerBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGGSCloth(on root: SCNNode) {
        if root.childNode(withName: "htGGSCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGGSCloth"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softXRayMarkerBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGGSBase(on root: SCNNode) {
        if root.childNode(withName: "htGGSBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGGSBase"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softXRayMarkerBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGGSShadow(on root: SCNNode) {
        if root.childNode(withName: "htGGSShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGGSShadow"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softXRayMarkerBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftXRayMarkerBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}

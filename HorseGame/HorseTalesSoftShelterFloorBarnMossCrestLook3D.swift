import SceneKit
import UIKit

/// Soft HT SoftShelterFloorBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftShelterFloorBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addFYCBlooms(on: root)
        addFYCStems(on: root)
        addFYCLeaves(on: root)
        addFYCBees(on: root)
        addFYCDew(on: root)
        addFYCGrass(on: root)
        addFYCButterfly(on: root)
        addFYCStone(on: root)
        addFYCSoil(on: root)
        addFYCCloth(on: root)
        addFYCBase(on: root)
        addFYCShadow(on: root)
        polishSoftShelterFloorBarnMossCrestMaterials(on: root)
    }

    private static func addFYCBlooms(on root: SCNNode) {
        if root.childNode(withName: "htFYCBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFYCBlooms"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<8 {
            let b = GeometryKit3D.softShelterFloorBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFYCStems(on root: SCNNode) {
        if root.childNode(withName: "htFYCStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFYCStems"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<8 {
            let st = GeometryKit3D.softShelterFloorBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addFYCLeaves(on root: SCNNode) {
        if root.childNode(withName: "htFYCLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFYCLeaves"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<5 {
            let l = GeometryKit3D.softShelterFloorBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addFYCBees(on root: SCNNode) {
        if root.childNode(withName: "htFYCBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFYCBees"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<3 {
            let b = GeometryKit3D.softShelterFloorBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFYCDew(on root: SCNNode) {
        if root.childNode(withName: "htFYCDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFYCDew"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<4 {
            let d = GeometryKit3D.softShelterFloorBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addFYCGrass(on root: SCNNode) {
        if root.childNode(withName: "htFYCGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFYCGrass"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<5 {
            let g = GeometryKit3D.softShelterFloorBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addFYCButterfly(on root: SCNNode) {
        if root.childNode(withName: "htFYCButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFYCButterfly"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<2 {
            let b = GeometryKit3D.softShelterFloorBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFYCStone(on root: SCNNode) {
        if root.childNode(withName: "htFYCStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFYCStone"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<3 {
            let st = GeometryKit3D.softShelterFloorBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addFYCSoil(on root: SCNNode) {
        if root.childNode(withName: "htFYCSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFYCSoil"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softShelterFloorBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFYCCloth(on root: SCNNode) {
        if root.childNode(withName: "htFYCCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFYCCloth"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softShelterFloorBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFYCBase(on root: SCNNode) {
        if root.childNode(withName: "htFYCBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFYCBase"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softShelterFloorBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFYCShadow(on root: SCNNode) {
        if root.childNode(withName: "htFYCShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFYCShadow"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softShelterFloorBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftShelterFloorBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}

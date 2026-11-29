import SceneKit
import UIKit

/// Soft HT SoftSteeringWheelCoverMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftSteeringWheelCoverMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addERRBlooms(on: root)
        addERRStems(on: root)
        addERRLeaves(on: root)
        addERRBees(on: root)
        addERRDew(on: root)
        addERRGrass(on: root)
        addERRButterfly(on: root)
        addERRStone(on: root)
        addERRSoil(on: root)
        addERRCloth(on: root)
        addERRBase(on: root)
        addERRShadow(on: root)
        polishSoftSteeringWheelCoverMossCrestMaterials(on: root)
    }

    private static func addERRBlooms(on root: SCNNode) {
        if root.childNode(withName: "htERRBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htERRBlooms"
        let p = WorldCoords3D.place(.house)
        for i in 0..<8 {
            let b = GeometryKit3D.softSteeringWheelCoverMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addERRStems(on root: SCNNode) {
        if root.childNode(withName: "htERRStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htERRStems"
        let p = WorldCoords3D.place(.house)
        for i in 0..<8 {
            let st = GeometryKit3D.softSteeringWheelCoverMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addERRLeaves(on root: SCNNode) {
        if root.childNode(withName: "htERRLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htERRLeaves"
        let p = WorldCoords3D.place(.house)
        for i in 0..<5 {
            let l = GeometryKit3D.softSteeringWheelCoverMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addERRBees(on root: SCNNode) {
        if root.childNode(withName: "htERRBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htERRBees"
        let p = WorldCoords3D.place(.house)
        for i in 0..<3 {
            let b = GeometryKit3D.softSteeringWheelCoverMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addERRDew(on root: SCNNode) {
        if root.childNode(withName: "htERRDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htERRDew"
        let p = WorldCoords3D.place(.house)
        for i in 0..<4 {
            let d = GeometryKit3D.softSteeringWheelCoverMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addERRGrass(on root: SCNNode) {
        if root.childNode(withName: "htERRGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htERRGrass"
        let p = WorldCoords3D.place(.house)
        for i in 0..<5 {
            let g = GeometryKit3D.softSteeringWheelCoverMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addERRButterfly(on root: SCNNode) {
        if root.childNode(withName: "htERRButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htERRButterfly"
        let p = WorldCoords3D.place(.house)
        for i in 0..<2 {
            let b = GeometryKit3D.softSteeringWheelCoverMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addERRStone(on root: SCNNode) {
        if root.childNode(withName: "htERRStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htERRStone"
        let p = WorldCoords3D.place(.house)
        for i in 0..<3 {
            let st = GeometryKit3D.softSteeringWheelCoverMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addERRSoil(on root: SCNNode) {
        if root.childNode(withName: "htERRSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htERRSoil"
        let p = WorldCoords3D.place(.house)
        let n = GeometryKit3D.softSteeringWheelCoverMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addERRCloth(on root: SCNNode) {
        if root.childNode(withName: "htERRCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htERRCloth"
        let p = WorldCoords3D.place(.house)
        let n = GeometryKit3D.softSteeringWheelCoverMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addERRBase(on root: SCNNode) {
        if root.childNode(withName: "htERRBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htERRBase"
        let p = WorldCoords3D.place(.house)
        let n = GeometryKit3D.softSteeringWheelCoverMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addERRShadow(on root: SCNNode) {
        if root.childNode(withName: "htERRShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htERRShadow"
        let p = WorldCoords3D.place(.house)
        let n = GeometryKit3D.softSteeringWheelCoverMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftSteeringWheelCoverMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}

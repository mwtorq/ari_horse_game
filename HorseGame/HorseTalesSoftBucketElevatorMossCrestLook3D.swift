import SceneKit
import UIKit

/// Soft HT SoftBucketElevatorMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftBucketElevatorMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addCBCBlooms(on: root)
        addCBCStems(on: root)
        addCBCLeaves(on: root)
        addCBCBees(on: root)
        addCBCDew(on: root)
        addCBCGrass(on: root)
        addCBCButterfly(on: root)
        addCBCStone(on: root)
        addCBCSoil(on: root)
        addCBCCloth(on: root)
        addCBCBase(on: root)
        addCBCShadow(on: root)
        polishSoftBucketElevatorMossCrestMaterials(on: root)
    }

    private static func addCBCBlooms(on root: SCNNode) {
        if root.childNode(withName: "htCBCBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCBCBlooms"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let b = GeometryKit3D.softBucketElevatorMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCBCStems(on root: SCNNode) {
        if root.childNode(withName: "htCBCStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCBCStems"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let st = GeometryKit3D.softBucketElevatorMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addCBCLeaves(on root: SCNNode) {
        if root.childNode(withName: "htCBCLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCBCLeaves"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let l = GeometryKit3D.softBucketElevatorMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addCBCBees(on root: SCNNode) {
        if root.childNode(withName: "htCBCBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCBCBees"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let b = GeometryKit3D.softBucketElevatorMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCBCDew(on root: SCNNode) {
        if root.childNode(withName: "htCBCDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCBCDew"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<4 {
            let d = GeometryKit3D.softBucketElevatorMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addCBCGrass(on root: SCNNode) {
        if root.childNode(withName: "htCBCGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCBCGrass"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let g = GeometryKit3D.softBucketElevatorMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addCBCButterfly(on root: SCNNode) {
        if root.childNode(withName: "htCBCButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCBCButterfly"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<2 {
            let b = GeometryKit3D.softBucketElevatorMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCBCStone(on root: SCNNode) {
        if root.childNode(withName: "htCBCStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCBCStone"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let st = GeometryKit3D.softBucketElevatorMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addCBCSoil(on root: SCNNode) {
        if root.childNode(withName: "htCBCSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCBCSoil"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softBucketElevatorMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCBCCloth(on root: SCNNode) {
        if root.childNode(withName: "htCBCCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCBCCloth"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softBucketElevatorMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCBCBase(on root: SCNNode) {
        if root.childNode(withName: "htCBCBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCBCBase"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softBucketElevatorMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCBCShadow(on root: SCNNode) {
        if root.childNode(withName: "htCBCShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCBCShadow"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softBucketElevatorMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftBucketElevatorMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}

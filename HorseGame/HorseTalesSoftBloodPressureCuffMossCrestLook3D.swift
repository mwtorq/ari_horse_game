import SceneKit
import UIKit

/// Soft HT SoftBloodPressureCuffMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftBloodPressureCuffMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addCKCBlooms(on: root)
        addCKCStems(on: root)
        addCKCLeaves(on: root)
        addCKCBees(on: root)
        addCKCDew(on: root)
        addCKCGrass(on: root)
        addCKCButterfly(on: root)
        addCKCStone(on: root)
        addCKCSoil(on: root)
        addCKCCloth(on: root)
        addCKCBase(on: root)
        addCKCShadow(on: root)
        polishSoftBloodPressureCuffMossCrestMaterials(on: root)
    }

    private static func addCKCBlooms(on root: SCNNode) {
        if root.childNode(withName: "htCKCBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCKCBlooms"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let b = GeometryKit3D.softBloodPressureCuffMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCKCStems(on root: SCNNode) {
        if root.childNode(withName: "htCKCStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCKCStems"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let st = GeometryKit3D.softBloodPressureCuffMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addCKCLeaves(on root: SCNNode) {
        if root.childNode(withName: "htCKCLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCKCLeaves"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let l = GeometryKit3D.softBloodPressureCuffMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addCKCBees(on root: SCNNode) {
        if root.childNode(withName: "htCKCBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCKCBees"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let b = GeometryKit3D.softBloodPressureCuffMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCKCDew(on root: SCNNode) {
        if root.childNode(withName: "htCKCDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCKCDew"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<4 {
            let d = GeometryKit3D.softBloodPressureCuffMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addCKCGrass(on root: SCNNode) {
        if root.childNode(withName: "htCKCGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCKCGrass"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let g = GeometryKit3D.softBloodPressureCuffMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addCKCButterfly(on root: SCNNode) {
        if root.childNode(withName: "htCKCButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCKCButterfly"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<2 {
            let b = GeometryKit3D.softBloodPressureCuffMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCKCStone(on root: SCNNode) {
        if root.childNode(withName: "htCKCStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCKCStone"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let st = GeometryKit3D.softBloodPressureCuffMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addCKCSoil(on root: SCNNode) {
        if root.childNode(withName: "htCKCSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCKCSoil"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softBloodPressureCuffMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCKCCloth(on root: SCNNode) {
        if root.childNode(withName: "htCKCCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCKCCloth"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softBloodPressureCuffMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCKCBase(on root: SCNNode) {
        if root.childNode(withName: "htCKCBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCKCBase"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softBloodPressureCuffMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCKCShadow(on root: SCNNode) {
        if root.childNode(withName: "htCKCShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCKCShadow"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softBloodPressureCuffMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftBloodPressureCuffMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}

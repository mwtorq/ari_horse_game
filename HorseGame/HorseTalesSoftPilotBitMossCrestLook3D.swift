import SceneKit
import UIKit

/// Soft HT SoftPilotBitMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftPilotBitMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addDECBlooms(on: root)
        addDECStems(on: root)
        addDECLeaves(on: root)
        addDECBees(on: root)
        addDECDew(on: root)
        addDECGrass(on: root)
        addDECButterfly(on: root)
        addDECStone(on: root)
        addDECSoil(on: root)
        addDECCloth(on: root)
        addDECBase(on: root)
        addDECShadow(on: root)
        polishSoftPilotBitMossCrestMaterials(on: root)
    }

    private static func addDECBlooms(on root: SCNNode) {
        if root.childNode(withName: "htDECBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDECBlooms"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let b = GeometryKit3D.softPilotBitMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDECStems(on root: SCNNode) {
        if root.childNode(withName: "htDECStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDECStems"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let st = GeometryKit3D.softPilotBitMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addDECLeaves(on root: SCNNode) {
        if root.childNode(withName: "htDECLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDECLeaves"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let l = GeometryKit3D.softPilotBitMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addDECBees(on root: SCNNode) {
        if root.childNode(withName: "htDECBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDECBees"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let b = GeometryKit3D.softPilotBitMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDECDew(on root: SCNNode) {
        if root.childNode(withName: "htDECDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDECDew"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<4 {
            let d = GeometryKit3D.softPilotBitMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addDECGrass(on root: SCNNode) {
        if root.childNode(withName: "htDECGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDECGrass"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let g = GeometryKit3D.softPilotBitMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addDECButterfly(on root: SCNNode) {
        if root.childNode(withName: "htDECButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDECButterfly"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<2 {
            let b = GeometryKit3D.softPilotBitMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDECStone(on root: SCNNode) {
        if root.childNode(withName: "htDECStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDECStone"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let st = GeometryKit3D.softPilotBitMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addDECSoil(on root: SCNNode) {
        if root.childNode(withName: "htDECSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDECSoil"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softPilotBitMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDECCloth(on root: SCNNode) {
        if root.childNode(withName: "htDECCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDECCloth"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softPilotBitMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDECBase(on root: SCNNode) {
        if root.childNode(withName: "htDECBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDECBase"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softPilotBitMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDECShadow(on root: SCNNode) {
        if root.childNode(withName: "htDECShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDECShadow"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softPilotBitMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftPilotBitMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}

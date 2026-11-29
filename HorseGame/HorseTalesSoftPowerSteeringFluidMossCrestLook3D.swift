import SceneKit
import UIKit

/// Soft HT SoftPowerSteeringFluidMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftPowerSteeringFluidMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addEDRBlooms(on: root)
        addEDRStems(on: root)
        addEDRLeaves(on: root)
        addEDRBees(on: root)
        addEDRDew(on: root)
        addEDRGrass(on: root)
        addEDRButterfly(on: root)
        addEDRStone(on: root)
        addEDRSoil(on: root)
        addEDRCloth(on: root)
        addEDRBase(on: root)
        addEDRShadow(on: root)
        polishSoftPowerSteeringFluidMossCrestMaterials(on: root)
    }

    private static func addEDRBlooms(on root: SCNNode) {
        if root.childNode(withName: "htEDRBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEDRBlooms"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let b = GeometryKit3D.softPowerSteeringFluidMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addEDRStems(on root: SCNNode) {
        if root.childNode(withName: "htEDRStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEDRStems"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let st = GeometryKit3D.softPowerSteeringFluidMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addEDRLeaves(on root: SCNNode) {
        if root.childNode(withName: "htEDRLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEDRLeaves"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let l = GeometryKit3D.softPowerSteeringFluidMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addEDRBees(on root: SCNNode) {
        if root.childNode(withName: "htEDRBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEDRBees"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let b = GeometryKit3D.softPowerSteeringFluidMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addEDRDew(on root: SCNNode) {
        if root.childNode(withName: "htEDRDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEDRDew"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<4 {
            let d = GeometryKit3D.softPowerSteeringFluidMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addEDRGrass(on root: SCNNode) {
        if root.childNode(withName: "htEDRGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEDRGrass"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let g = GeometryKit3D.softPowerSteeringFluidMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addEDRButterfly(on root: SCNNode) {
        if root.childNode(withName: "htEDRButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEDRButterfly"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<2 {
            let b = GeometryKit3D.softPowerSteeringFluidMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addEDRStone(on root: SCNNode) {
        if root.childNode(withName: "htEDRStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEDRStone"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let st = GeometryKit3D.softPowerSteeringFluidMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addEDRSoil(on root: SCNNode) {
        if root.childNode(withName: "htEDRSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEDRSoil"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softPowerSteeringFluidMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addEDRCloth(on root: SCNNode) {
        if root.childNode(withName: "htEDRCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEDRCloth"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softPowerSteeringFluidMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addEDRBase(on root: SCNNode) {
        if root.childNode(withName: "htEDRBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEDRBase"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softPowerSteeringFluidMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addEDRShadow(on root: SCNNode) {
        if root.childNode(withName: "htEDRShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEDRShadow"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softPowerSteeringFluidMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftPowerSteeringFluidMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}

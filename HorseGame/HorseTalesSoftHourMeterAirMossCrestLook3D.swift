import SceneKit
import UIKit

/// Soft HT SoftHourMeterAirMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftHourMeterAirMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addEMIBlooms(on: root)
        addEMIStems(on: root)
        addEMILeaves(on: root)
        addEMIBees(on: root)
        addEMIDew(on: root)
        addEMIGrass(on: root)
        addEMIButterfly(on: root)
        addEMIStone(on: root)
        addEMISoil(on: root)
        addEMICloth(on: root)
        addEMIBase(on: root)
        addEMIShadow(on: root)
        polishSoftHourMeterAirMossCrestMaterials(on: root)
    }

    private static func addEMIBlooms(on root: SCNNode) {
        if root.childNode(withName: "htEMIBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEMIBlooms"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<8 {
            let b = GeometryKit3D.softHourMeterAirMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addEMIStems(on root: SCNNode) {
        if root.childNode(withName: "htEMIStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEMIStems"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<8 {
            let st = GeometryKit3D.softHourMeterAirMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addEMILeaves(on root: SCNNode) {
        if root.childNode(withName: "htEMILeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEMILeaves"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<5 {
            let l = GeometryKit3D.softHourMeterAirMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addEMIBees(on root: SCNNode) {
        if root.childNode(withName: "htEMIBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEMIBees"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<3 {
            let b = GeometryKit3D.softHourMeterAirMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addEMIDew(on root: SCNNode) {
        if root.childNode(withName: "htEMIDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEMIDew"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<4 {
            let d = GeometryKit3D.softHourMeterAirMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addEMIGrass(on root: SCNNode) {
        if root.childNode(withName: "htEMIGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEMIGrass"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<5 {
            let g = GeometryKit3D.softHourMeterAirMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addEMIButterfly(on root: SCNNode) {
        if root.childNode(withName: "htEMIButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEMIButterfly"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<2 {
            let b = GeometryKit3D.softHourMeterAirMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addEMIStone(on root: SCNNode) {
        if root.childNode(withName: "htEMIStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEMIStone"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<3 {
            let st = GeometryKit3D.softHourMeterAirMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addEMISoil(on root: SCNNode) {
        if root.childNode(withName: "htEMISoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEMISoil"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softHourMeterAirMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addEMICloth(on root: SCNNode) {
        if root.childNode(withName: "htEMICloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEMICloth"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softHourMeterAirMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addEMIBase(on root: SCNNode) {
        if root.childNode(withName: "htEMIBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEMIBase"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softHourMeterAirMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addEMIShadow(on root: SCNNode) {
        if root.childNode(withName: "htEMIShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEMIShadow"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softHourMeterAirMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftHourMeterAirMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}

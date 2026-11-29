import SceneKit
import UIKit

/// Soft HT SoftRosetteYellowMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftRosetteYellowMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addIRIBlooms(on: root)
        addIRIStems(on: root)
        addIRILeaves(on: root)
        addIRIBees(on: root)
        addIRIDew(on: root)
        addIRIGrass(on: root)
        addIRIButterfly(on: root)
        addIRIStone(on: root)
        addIRISoil(on: root)
        addIRICloth(on: root)
        addIRIBase(on: root)
        addIRIShadow(on: root)
        polishSoftRosetteYellowMossCrestMaterials(on: root)
    }

    private static func addIRIBlooms(on root: SCNNode) {
        if root.childNode(withName: "htIRIBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIRIBlooms"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let b = GeometryKit3D.softRosetteYellowMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addIRIStems(on root: SCNNode) {
        if root.childNode(withName: "htIRIStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIRIStems"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let st = GeometryKit3D.softRosetteYellowMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addIRILeaves(on root: SCNNode) {
        if root.childNode(withName: "htIRILeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIRILeaves"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let l = GeometryKit3D.softRosetteYellowMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addIRIBees(on root: SCNNode) {
        if root.childNode(withName: "htIRIBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIRIBees"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let b = GeometryKit3D.softRosetteYellowMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addIRIDew(on root: SCNNode) {
        if root.childNode(withName: "htIRIDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIRIDew"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<4 {
            let d = GeometryKit3D.softRosetteYellowMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addIRIGrass(on root: SCNNode) {
        if root.childNode(withName: "htIRIGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIRIGrass"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let g = GeometryKit3D.softRosetteYellowMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addIRIButterfly(on root: SCNNode) {
        if root.childNode(withName: "htIRIButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIRIButterfly"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<2 {
            let b = GeometryKit3D.softRosetteYellowMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addIRIStone(on root: SCNNode) {
        if root.childNode(withName: "htIRIStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIRIStone"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let st = GeometryKit3D.softRosetteYellowMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addIRISoil(on root: SCNNode) {
        if root.childNode(withName: "htIRISoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIRISoil"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softRosetteYellowMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addIRICloth(on root: SCNNode) {
        if root.childNode(withName: "htIRICloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIRICloth"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softRosetteYellowMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addIRIBase(on root: SCNNode) {
        if root.childNode(withName: "htIRIBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIRIBase"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softRosetteYellowMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addIRIShadow(on root: SCNNode) {
        if root.childNode(withName: "htIRIShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIRIShadow"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softRosetteYellowMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftRosetteYellowMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}

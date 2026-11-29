import SceneKit
import UIKit

/// Soft HT SoftBuckleCaseBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftBuckleCaseBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addKPIBlooms(on: root)
        addKPIStems(on: root)
        addKPILeaves(on: root)
        addKPIBees(on: root)
        addKPIDew(on: root)
        addKPIGrass(on: root)
        addKPIButterfly(on: root)
        addKPIStone(on: root)
        addKPISoil(on: root)
        addKPICloth(on: root)
        addKPIBase(on: root)
        addKPIShadow(on: root)
        polishSoftBuckleCaseBarnMossCrestMaterials(on: root)
    }

    private static func addKPIBlooms(on root: SCNNode) {
        if root.childNode(withName: "htKPIBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKPIBlooms"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let b = GeometryKit3D.softBuckleCaseBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addKPIStems(on root: SCNNode) {
        if root.childNode(withName: "htKPIStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKPIStems"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let st = GeometryKit3D.softBuckleCaseBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addKPILeaves(on root: SCNNode) {
        if root.childNode(withName: "htKPILeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKPILeaves"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let l = GeometryKit3D.softBuckleCaseBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addKPIBees(on root: SCNNode) {
        if root.childNode(withName: "htKPIBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKPIBees"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let b = GeometryKit3D.softBuckleCaseBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addKPIDew(on root: SCNNode) {
        if root.childNode(withName: "htKPIDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKPIDew"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<4 {
            let d = GeometryKit3D.softBuckleCaseBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addKPIGrass(on root: SCNNode) {
        if root.childNode(withName: "htKPIGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKPIGrass"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let g = GeometryKit3D.softBuckleCaseBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addKPIButterfly(on root: SCNNode) {
        if root.childNode(withName: "htKPIButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKPIButterfly"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<2 {
            let b = GeometryKit3D.softBuckleCaseBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addKPIStone(on root: SCNNode) {
        if root.childNode(withName: "htKPIStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKPIStone"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let st = GeometryKit3D.softBuckleCaseBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addKPISoil(on root: SCNNode) {
        if root.childNode(withName: "htKPISoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKPISoil"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softBuckleCaseBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addKPICloth(on root: SCNNode) {
        if root.childNode(withName: "htKPICloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKPICloth"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softBuckleCaseBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addKPIBase(on root: SCNNode) {
        if root.childNode(withName: "htKPIBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKPIBase"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softBuckleCaseBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addKPIShadow(on root: SCNNode) {
        if root.childNode(withName: "htKPIShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKPIShadow"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softBuckleCaseBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftBuckleCaseBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}

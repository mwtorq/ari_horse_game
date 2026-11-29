import SceneKit
import UIKit

/// Soft HT SoftHospitalPlateMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftHospitalPlateMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addCGGBlooms(on: root)
        addCGGStems(on: root)
        addCGGLeaves(on: root)
        addCGGBees(on: root)
        addCGGDew(on: root)
        addCGGGrass(on: root)
        addCGGButterfly(on: root)
        addCGGStone(on: root)
        addCGGSoil(on: root)
        addCGGCloth(on: root)
        addCGGBase(on: root)
        addCGGShadow(on: root)
        polishSoftHospitalPlateMossCrestMaterials(on: root)
    }

    private static func addCGGBlooms(on root: SCNNode) {
        if root.childNode(withName: "htCGGBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCGGBlooms"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let b = GeometryKit3D.softHospitalPlateMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCGGStems(on root: SCNNode) {
        if root.childNode(withName: "htCGGStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCGGStems"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let st = GeometryKit3D.softHospitalPlateMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addCGGLeaves(on root: SCNNode) {
        if root.childNode(withName: "htCGGLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCGGLeaves"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let l = GeometryKit3D.softHospitalPlateMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addCGGBees(on root: SCNNode) {
        if root.childNode(withName: "htCGGBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCGGBees"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let b = GeometryKit3D.softHospitalPlateMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCGGDew(on root: SCNNode) {
        if root.childNode(withName: "htCGGDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCGGDew"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<4 {
            let d = GeometryKit3D.softHospitalPlateMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addCGGGrass(on root: SCNNode) {
        if root.childNode(withName: "htCGGGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCGGGrass"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let g = GeometryKit3D.softHospitalPlateMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addCGGButterfly(on root: SCNNode) {
        if root.childNode(withName: "htCGGButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCGGButterfly"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<2 {
            let b = GeometryKit3D.softHospitalPlateMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCGGStone(on root: SCNNode) {
        if root.childNode(withName: "htCGGStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCGGStone"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let st = GeometryKit3D.softHospitalPlateMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addCGGSoil(on root: SCNNode) {
        if root.childNode(withName: "htCGGSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCGGSoil"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softHospitalPlateMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCGGCloth(on root: SCNNode) {
        if root.childNode(withName: "htCGGCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCGGCloth"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softHospitalPlateMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCGGBase(on root: SCNNode) {
        if root.childNode(withName: "htCGGBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCGGBase"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softHospitalPlateMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCGGShadow(on root: SCNNode) {
        if root.childNode(withName: "htCGGShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCGGShadow"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softHospitalPlateMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftHospitalPlateMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}

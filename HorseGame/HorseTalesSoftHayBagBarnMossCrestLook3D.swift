import SceneKit
import UIKit

/// Soft HT SoftHayBagBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftHayBagBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addFPIBlooms(on: root)
        addFPIStems(on: root)
        addFPILeaves(on: root)
        addFPIBees(on: root)
        addFPIDew(on: root)
        addFPIGrass(on: root)
        addFPIButterfly(on: root)
        addFPIStone(on: root)
        addFPISoil(on: root)
        addFPICloth(on: root)
        addFPIBase(on: root)
        addFPIShadow(on: root)
        polishSoftHayBagBarnMossCrestMaterials(on: root)
    }

    private static func addFPIBlooms(on root: SCNNode) {
        if root.childNode(withName: "htFPIBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFPIBlooms"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let b = GeometryKit3D.softHayBagBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFPIStems(on root: SCNNode) {
        if root.childNode(withName: "htFPIStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFPIStems"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let st = GeometryKit3D.softHayBagBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addFPILeaves(on root: SCNNode) {
        if root.childNode(withName: "htFPILeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFPILeaves"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let l = GeometryKit3D.softHayBagBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addFPIBees(on root: SCNNode) {
        if root.childNode(withName: "htFPIBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFPIBees"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let b = GeometryKit3D.softHayBagBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFPIDew(on root: SCNNode) {
        if root.childNode(withName: "htFPIDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFPIDew"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<4 {
            let d = GeometryKit3D.softHayBagBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addFPIGrass(on root: SCNNode) {
        if root.childNode(withName: "htFPIGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFPIGrass"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let g = GeometryKit3D.softHayBagBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addFPIButterfly(on root: SCNNode) {
        if root.childNode(withName: "htFPIButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFPIButterfly"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<2 {
            let b = GeometryKit3D.softHayBagBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFPIStone(on root: SCNNode) {
        if root.childNode(withName: "htFPIStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFPIStone"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let st = GeometryKit3D.softHayBagBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addFPISoil(on root: SCNNode) {
        if root.childNode(withName: "htFPISoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFPISoil"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softHayBagBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFPICloth(on root: SCNNode) {
        if root.childNode(withName: "htFPICloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFPICloth"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softHayBagBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFPIBase(on root: SCNNode) {
        if root.childNode(withName: "htFPIBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFPIBase"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softHayBagBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFPIShadow(on root: SCNNode) {
        if root.childNode(withName: "htFPIShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFPIShadow"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softHayBagBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftHayBagBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}

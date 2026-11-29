import SceneKit
import UIKit

/// Soft HT SoftHayFeederBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftHayFeederBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addFYIBlooms(on: root)
        addFYIStems(on: root)
        addFYILeaves(on: root)
        addFYIBees(on: root)
        addFYIDew(on: root)
        addFYIGrass(on: root)
        addFYIButterfly(on: root)
        addFYIStone(on: root)
        addFYISoil(on: root)
        addFYICloth(on: root)
        addFYIBase(on: root)
        addFYIShadow(on: root)
        polishSoftHayFeederBarnMossCrestMaterials(on: root)
    }

    private static func addFYIBlooms(on root: SCNNode) {
        if root.childNode(withName: "htFYIBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFYIBlooms"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let b = GeometryKit3D.softHayFeederBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFYIStems(on root: SCNNode) {
        if root.childNode(withName: "htFYIStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFYIStems"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let st = GeometryKit3D.softHayFeederBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addFYILeaves(on root: SCNNode) {
        if root.childNode(withName: "htFYILeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFYILeaves"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let l = GeometryKit3D.softHayFeederBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addFYIBees(on root: SCNNode) {
        if root.childNode(withName: "htFYIBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFYIBees"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let b = GeometryKit3D.softHayFeederBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFYIDew(on root: SCNNode) {
        if root.childNode(withName: "htFYIDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFYIDew"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<4 {
            let d = GeometryKit3D.softHayFeederBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addFYIGrass(on root: SCNNode) {
        if root.childNode(withName: "htFYIGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFYIGrass"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let g = GeometryKit3D.softHayFeederBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addFYIButterfly(on root: SCNNode) {
        if root.childNode(withName: "htFYIButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFYIButterfly"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<2 {
            let b = GeometryKit3D.softHayFeederBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFYIStone(on root: SCNNode) {
        if root.childNode(withName: "htFYIStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFYIStone"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let st = GeometryKit3D.softHayFeederBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addFYISoil(on root: SCNNode) {
        if root.childNode(withName: "htFYISoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFYISoil"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softHayFeederBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFYICloth(on root: SCNNode) {
        if root.childNode(withName: "htFYICloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFYICloth"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softHayFeederBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFYIBase(on root: SCNNode) {
        if root.childNode(withName: "htFYIBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFYIBase"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softHayFeederBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFYIShadow(on root: SCNNode) {
        if root.childNode(withName: "htFYIShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFYIShadow"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softHayFeederBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftHayFeederBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
